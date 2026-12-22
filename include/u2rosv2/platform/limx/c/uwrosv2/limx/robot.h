/** Public limx Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_LIMX_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.limx.v1"
#define UWROSV2_LIMX_DEFAULT_VERSION UINT32_C(65536)
#define UWROSV2_LIMX_DEFAULT_PROFILE_ID UINT32_C(1313700722)
#define UWROSV2_LIMX_HAS_PROFILE 1
#define UWROSV2_LIMX_HAS_RT 0
#define UWROSV2_LIMX_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_LIMX_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_LIMX_WIRE_TYPE_COUNT 1u
#define UWROSV2_LIMX_PROFILE_COUNT 2u
#define UWROSV2_LIMX_OFFICIAL_RECORD_COUNT 18u
#define UWROSV2_LIMX_OFFICIAL_CONSTANT_COUNT 13u
#define UWROSV2_LIMX_ROUTE_COUNT 6u
#define UWROSV2_LIMX_ROUTE_SAMPLE_COUNT 6u
#define UWROSV2_LIMX_FEEDBACK_ROUTE_COUNT 2u
#define UWROSV2_LIMX_COMMAND_ROUTE_COUNT 4u
#define UWROSV2_LIMX_RT_OP_COUNT 0u
#define UWROSV2_LIMX_NATIVE_METHOD_COUNT 16u
#define UWROSV2_LIMX_AGP_HEADER_LEN 24u
#define UWROSV2_LIMX_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_LIMX_PROFILE_LIMXSDK_ROS2_1_0_0 UINT32_C(3293243281)
#define UWROSV2_LIMX_PROFILE_LIMXSDK_1_0_0 UINT32_C(1313700722)
#define UWROSV2_LIMX_WIRE_TYPE_LIMXSDK_MSG_PERCEPTION_MSGS_HEIGHTESTIMATERESULT UINT32_C(1)
#define UWROSV2_LIMX_CONST_LIMXSDK_MSG_ROBOTCMD_MODE_SET_ZERO INT32_C(0)
#define UWROSV2_LIMX_CONST_LIMXSDK_MSG_ROBOTCMD_MODE_STAND INT32_C(1)
#define UWROSV2_LIMX_CONST_LIMXSDK_MSG_ROBOTCMD_MODE_WALK INT32_C(2)
#define UWROSV2_LIMX_CONST_LIMXSDK_MSG_ROBOTCMD_MODE_DAMPING INT32_C(3)
#define UWROSV2_LIMX_CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_OK INT32_C(0)
#define UWROSV2_LIMX_CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_WARN INT32_C(1)
#define UWROSV2_LIMX_CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_ERROR INT32_C(2)
#define UWROSV2_LIMX_CONST_LIMXSDK_MSG_ROBOTSTATE_POINTFOOT_DOF INT32_C(6)
#define UWROSV2_LIMX_CONST_LIMXSDK_MSG_ROBOTCMD_MODE_CALIBRATION INT32_C(4)
#define UWROSV2_LIMX_CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_FATAL INT32_C(3)
#define UWROSV2_LIMX_CONST_LIMXSDK_MSG_ROBOTSTATE_HUMANOID_DOF INT32_C(31)
#define UWROSV2_LIMX_CONST_LIMXSDK_MSG_ROBOTSTATE_WHEELEDBIPED_DOF INT32_C(8)
#define UWROSV2_LIMX_CONST_LIMXSDK_MSG_SAFETYLIMIT_DEFAULT_CONTROL_HZ INT32_C(500)

#if defined(__wasm__)
# define U2ROS_LIMX_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.limx.v1"), import_name(name)))
#else
# define U2ROS_LIMX_IMPORT(name)
#endif
U2ROS_LIMX_IMPORT("version") uint32_t u2ros_limx_version(void);
U2ROS_LIMX_IMPORT("profile") uint32_t u2ros_limx_profile(void);
U2ROS_LIMX_IMPORT("wire.decode") uint32_t u2ros_limx_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_LIMX_IMPORT("wire.encode") uint32_t u2ros_limx_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_LIMX_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_LIMX_IO(name, symbol) U2ROS_LIMX_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_LIMX_IO("feedback.submit", u2ros_limx_feedback_submit);
U2ROS_LIMX_IO("feedback.take", u2ros_limx_feedback_take);
U2ROS_LIMX_IO("command.submit", u2ros_limx_command_submit);
U2ROS_LIMX_IO("command.result", u2ros_limx_command_result);
#undef U2ROS_LIMX_IO
#undef U2ROS_LIMX_IMPORT

static const uint8_t uwrosv2_limx_observation_template[38] = {
    0x0c, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xe4, 0x3f, 0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61,
    0x6d, 0x65
};

typedef struct {
    double estimate_height;
    uint32_t header_seq;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[2048];
    size_t wire_size;
    size_t wire_positions[2];
} uwrosv2_limx_observation_t;

static inline void uwrosv2_limx_observation_init(uwrosv2_limx_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->estimate_height = 0.625;
    rec->header_seq = 524u;
}
static inline uwrosv2_limx_observation_t uwrosv2_limx_observation_sample(void) {
    uwrosv2_limx_observation_t rec;
    uwrosv2_limx_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_limx_observation_decode(const uint8_t *data, size_t size, uwrosv2_limx_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[2];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)4u, (size_t)0u },
        { (size_t)0u, (size_t)0u },
    };
    uint64_t bits[2];
    if (!uwrosv2_obs_project_batch_at(data, size, 0u, uwrosv2_limx_observation_layout, sizeof uwrosv2_limx_observation_layout / sizeof uwrosv2_limx_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    { const uint64_t w_ = (uint64_t)bits[0]; memcpy(&out->estimate_height, &w_, sizeof w_); }
    out->header_seq = (uint32_t)bits[1];
    return 1;
}

static inline size_t uwrosv2_limx_observation_encode(const uwrosv2_limx_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_limx_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 21u;
    if (at0 > n || 8u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 0u;
    if (at1 > n || 4u > n - at1) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_limx_observation_template, n);
    {
        uint64_t _bits = 0; memcpy(&_bits, &(rec->estimate_height), 8);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at0]), &_bits, 8u);
        #else
        (&(out[at0]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at0]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at0]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at0]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        (&(out[at0]))[4] = (uint8_t)((_bits >> 32) & 0xffu);
        (&(out[at0]))[5] = (uint8_t)((_bits >> 40) & 0xffu);
        (&(out[at0]))[6] = (uint8_t)((_bits >> 48) & 0xffu);
        (&(out[at0]))[7] = (uint8_t)((_bits >> 56) & 0xffu);
        #endif
    }
    {
        uint32_t _bits = (uint32_t)(rec->header_seq);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at1]), &_bits, 4u);
        #else
        (&(out[at1]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at1]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at1]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at1]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_limx_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_limx_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_limx_client_t;

static inline uwrosv2_limx_client_t uwrosv2_limx_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_limx_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_limx_client_version(void) { return u2ros_limx_version(); }
static inline uint32_t uwrosv2_limx_client_profile(void) { return u2ros_limx_profile(); }

static inline uint32_t uwrosv2_limx_client_encode_wire_at(const uwrosv2_limx_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_limx_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_limx_client_decode_wire_at(const uwrosv2_limx_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_limx_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_limx_client_feedback_submit_at(const uwrosv2_limx_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_limx_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_limx_client_feedback_take_at(const uwrosv2_limx_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_limx_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_limx_client_command_submit_at(const uwrosv2_limx_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_limx_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_limx_client_command_result_at(const uwrosv2_limx_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_limx_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_limx_client_encode_wire(const uwrosv2_limx_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_LIMX_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_limx_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_limx_client_decode_wire(const uwrosv2_limx_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_LIMX_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_limx_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_limx_client_feedback_submit(const uwrosv2_limx_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_limx_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_limx_client_feedback_take(const uwrosv2_limx_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_limx_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_limx_client_command_submit(const uwrosv2_limx_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_limx_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_limx_client_command_result(const uwrosv2_limx_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_limx_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_limx_client_submit_command_seq(const uwrosv2_limx_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_limx_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_limx_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_limx_client_submit_feedback_seq(const uwrosv2_limx_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_limx_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_limx_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_limx_client_encode_observation_wire(const uwrosv2_limx_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_limx_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[2048];
    size_t rlen = uwrosv2_limx_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_limx_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_limx_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_limx_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",limxsdk::msg::perception_msgs::HeightEstimateResult,limxsdk::msg::RobotCmd,limxsdk::msg::RobotState,limxsdk::msg::ImuData,limxsdk::msg::SensorJoy,limxsdk::msg::DiagnosticValue,limxsdk::msg::TwistCmd,limxsdk::msg::WheelState,limxsdk::msg::MotorControlParam,limxsdk::msg::SafetyLimit,limxsdk::msg::CalibrationRequest,limxsdk::msg::CalibrationResponse,limxsdk::srv::SetModeRequest,limxsdk::srv::SetModeResponse,limxsdk::srv::CalibrateImuRequest,limxsdk::srv::CalibrateImuResponse,limxsdk::msg::FootContactState,limxsdk::msg::PowerMetrics,"
    };
    return uwrosv2_limx_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_limx_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/limx/read,/limx/read,/limx/call,/limx/publish,/limx/publish,/limx/call,"
    };
    return uwrosv2_limx_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_limx_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/limx/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/limx/call,/limx/publish,"
    };
    if (uwrosv2_limx_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_limx_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_limx_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_limx_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_limx_agp_page_t;

static inline size_t uwrosv2_limx_agp_encode_page(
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

static inline int uwrosv2_limx_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_limx_agp_page_t *out) {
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

/* Vendor Domain SDK: LimX Dynamics Tron1 / PointFoot C++ & ROS2 SDK (12 DOF @ 1000 Hz) */
#define UWROSV2_LIMX_DOMAIN_DOF 12u
#define UWROSV2_LIMX_DOMAIN_CONTROL_HZ 1000u
#define UWROSV2_LIMX_LIMX_MODE_IDLE INT32_C(0)
#define UWROSV2_LIMX_LIMX_MODE_STAND INT32_C(1)
#define UWROSV2_LIMX_LIMX_MODE_WALK INT32_C(2)
#define UWROSV2_LIMX_LIMX_MODE_DAMPING INT32_C(3)
#define UWROSV2_LIMX_LIMX_MOTOR_KP_ACTIVE INT32_C(1)
#define UWROSV2_LIMX_LIMX_PERCEPT_FLAT INT32_C(0)
#define UWROSV2_LIMX_LIMX_PERCEPT_STAIRS INT32_C(1)
#define UWROSV2_LIMX_LIMX_IMU_CALIB_OK INT32_C(1)

static inline void uwrosv2_limx_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_limx_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* LimxLocomotionModeCmd: LimX PointFoot/Tron1 stand/walk FSM transition command */
typedef struct {
    int32_t loco_mode_code; /* enum [0..5] */
    int32_t percept_mode_code; /* enum [0..3] */
    int32_t motor_enable_bit; /* bool [0..1] */
    int32_t stand_height_mm; /* mm [350..850] */
    int32_t watchdog_ms; /* ms [5..2000] */
} uwrosv2_limx_limx_locomotion_mode_cmd_t;
static inline uwrosv2_limx_limx_locomotion_mode_cmd_t uwrosv2_limx_limx_locomotion_mode_cmd_sample(void) {
    uwrosv2_limx_limx_locomotion_mode_cmd_t r = { INT32_C(2), INT32_C(1), INT32_C(1), INT32_C(620), INT32_C(50) };
    return r;
}
static inline int uwrosv2_limx_limx_locomotion_mode_cmd_validate(const uwrosv2_limx_limx_locomotion_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->loco_mode_code < INT32_C(0) || r->loco_mode_code > INT32_C(5)) return 0;
    if (r->percept_mode_code < INT32_C(0) || r->percept_mode_code > INT32_C(3)) return 0;
    if (r->motor_enable_bit < INT32_C(0) || r->motor_enable_bit > INT32_C(1)) return 0;
    if (r->stand_height_mm < INT32_C(350) || r->stand_height_mm > INT32_C(850)) return 0;
    if (r->watchdog_ms < INT32_C(5) || r->watchdog_ms > INT32_C(2000)) return 0;
    return 1;
}
static inline size_t uwrosv2_limx_limx_locomotion_mode_cmd_encode(const uwrosv2_limx_limx_locomotion_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_limx_limx_locomotion_mode_cmd_validate(r)) return 0u;
    uwrosv2_limx_put_i32_le(out, INT32_C(1464996609));
    uwrosv2_limx_put_i32_le(out + 4u, r->loco_mode_code);
    uwrosv2_limx_put_i32_le(out + 8u, r->percept_mode_code);
    uwrosv2_limx_put_i32_le(out + 12u, r->motor_enable_bit);
    uwrosv2_limx_put_i32_le(out + 16u, r->stand_height_mm);
    uwrosv2_limx_put_i32_le(out + 20u, r->watchdog_ms);
    return 24u;
}
static inline int uwrosv2_limx_limx_locomotion_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_limx_limx_locomotion_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_limx_get_i32_le(data) != INT32_C(1464996609)) return 0;
    out->loco_mode_code = uwrosv2_limx_get_i32_le(data + 4u);
    out->percept_mode_code = uwrosv2_limx_get_i32_le(data + 8u);
    out->motor_enable_bit = uwrosv2_limx_get_i32_le(data + 12u);
    out->stand_height_mm = uwrosv2_limx_get_i32_le(data + 16u);
    out->watchdog_ms = uwrosv2_limx_get_i32_le(data + 20u);
    return uwrosv2_limx_limx_locomotion_mode_cmd_validate(out);
}

/* LimxPointFootMotorCmd: 1kHz LimX PointFoot low-level joint PD + torque setpoint */
typedef struct {
    int32_t leg_slot_idx; /* leg [0..1] */
    int32_t motor_idx; /* joint [0..11] */
    int32_t q_des_mrad; /* mrad [-3142..3142] */
    int32_t dq_des_mrad_s; /* mrad/s [-12000..12000] */
    int32_t tau_ff_mnm; /* mNm [-80000..80000] */
} uwrosv2_limx_limx_point_foot_motor_cmd_t;
static inline uwrosv2_limx_limx_point_foot_motor_cmd_t uwrosv2_limx_limx_point_foot_motor_cmd_sample(void) {
    uwrosv2_limx_limx_point_foot_motor_cmd_t r = { INT32_C(0), INT32_C(2), INT32_C(-450), INT32_C(800), INT32_C(9500) };
    return r;
}
static inline int uwrosv2_limx_limx_point_foot_motor_cmd_validate(const uwrosv2_limx_limx_point_foot_motor_cmd_t *r) {
    if (!r) return 0;
    if (r->leg_slot_idx < INT32_C(0) || r->leg_slot_idx > INT32_C(1)) return 0;
    if (r->motor_idx < INT32_C(0) || r->motor_idx > INT32_C(11)) return 0;
    if (r->q_des_mrad < INT32_C(-3142) || r->q_des_mrad > INT32_C(3142)) return 0;
    if (r->dq_des_mrad_s < INT32_C(-12000) || r->dq_des_mrad_s > INT32_C(12000)) return 0;
    if (r->tau_ff_mnm < INT32_C(-80000) || r->tau_ff_mnm > INT32_C(80000)) return 0;
    return 1;
}
static inline size_t uwrosv2_limx_limx_point_foot_motor_cmd_encode(const uwrosv2_limx_limx_point_foot_motor_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_limx_limx_point_foot_motor_cmd_validate(r)) return 0u;
    uwrosv2_limx_put_i32_le(out, INT32_C(1464996610));
    uwrosv2_limx_put_i32_le(out + 4u, r->leg_slot_idx);
    uwrosv2_limx_put_i32_le(out + 8u, r->motor_idx);
    uwrosv2_limx_put_i32_le(out + 12u, r->q_des_mrad);
    uwrosv2_limx_put_i32_le(out + 16u, r->dq_des_mrad_s);
    uwrosv2_limx_put_i32_le(out + 20u, r->tau_ff_mnm);
    return 24u;
}
static inline int uwrosv2_limx_limx_point_foot_motor_cmd_decode(const uint8_t *data, size_t len, uwrosv2_limx_limx_point_foot_motor_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_limx_get_i32_le(data) != INT32_C(1464996610)) return 0;
    out->leg_slot_idx = uwrosv2_limx_get_i32_le(data + 4u);
    out->motor_idx = uwrosv2_limx_get_i32_le(data + 8u);
    out->q_des_mrad = uwrosv2_limx_get_i32_le(data + 12u);
    out->dq_des_mrad_s = uwrosv2_limx_get_i32_le(data + 16u);
    out->tau_ff_mnm = uwrosv2_limx_get_i32_le(data + 20u);
    return uwrosv2_limx_limx_point_foot_motor_cmd_validate(out);
}

/* LimxSensorCalibCmd: LimX height-map perception and IMU bias calibration trigger */
typedef struct {
    int32_t calib_action_code; /* enum [0..3] */
    int32_t height_grid_hz; /* Hz [5..100] */
    int32_t imu_rate_hz; /* Hz [100..1000] */
    int32_t frame_width_cells; /* cells [8..256] */
    int32_t diag_verbose_bit; /* bool [0..1] */
} uwrosv2_limx_limx_sensor_calib_cmd_t;
static inline uwrosv2_limx_limx_sensor_calib_cmd_t uwrosv2_limx_limx_sensor_calib_cmd_sample(void) {
    uwrosv2_limx_limx_sensor_calib_cmd_t r = { INT32_C(1), INT32_C(30), INT32_C(500), INT32_C(64), INT32_C(1) };
    return r;
}
static inline int uwrosv2_limx_limx_sensor_calib_cmd_validate(const uwrosv2_limx_limx_sensor_calib_cmd_t *r) {
    if (!r) return 0;
    if (r->calib_action_code < INT32_C(0) || r->calib_action_code > INT32_C(3)) return 0;
    if (r->height_grid_hz < INT32_C(5) || r->height_grid_hz > INT32_C(100)) return 0;
    if (r->imu_rate_hz < INT32_C(100) || r->imu_rate_hz > INT32_C(1000)) return 0;
    if (r->frame_width_cells < INT32_C(8) || r->frame_width_cells > INT32_C(256)) return 0;
    if (r->diag_verbose_bit < INT32_C(0) || r->diag_verbose_bit > INT32_C(1)) return 0;
    return 1;
}
static inline size_t uwrosv2_limx_limx_sensor_calib_cmd_encode(const uwrosv2_limx_limx_sensor_calib_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_limx_limx_sensor_calib_cmd_validate(r)) return 0u;
    uwrosv2_limx_put_i32_le(out, INT32_C(1464996611));
    uwrosv2_limx_put_i32_le(out + 4u, r->calib_action_code);
    uwrosv2_limx_put_i32_le(out + 8u, r->height_grid_hz);
    uwrosv2_limx_put_i32_le(out + 12u, r->imu_rate_hz);
    uwrosv2_limx_put_i32_le(out + 16u, r->frame_width_cells);
    uwrosv2_limx_put_i32_le(out + 20u, r->diag_verbose_bit);
    return 24u;
}
static inline int uwrosv2_limx_limx_sensor_calib_cmd_decode(const uint8_t *data, size_t len, uwrosv2_limx_limx_sensor_calib_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_limx_get_i32_le(data) != INT32_C(1464996611)) return 0;
    out->calib_action_code = uwrosv2_limx_get_i32_le(data + 4u);
    out->height_grid_hz = uwrosv2_limx_get_i32_le(data + 8u);
    out->imu_rate_hz = uwrosv2_limx_get_i32_le(data + 12u);
    out->frame_width_cells = uwrosv2_limx_get_i32_le(data + 16u);
    out->diag_verbose_bit = uwrosv2_limx_get_i32_le(data + 20u);
    return uwrosv2_limx_limx_sensor_calib_cmd_validate(out);
}

/* LimxDiagnosticTelemetry: LimX PointFoot HeightEstimateResult, RobotState, and Diag */
typedef struct {
    int32_t loco_mode_code; /* enum [0..5] */
    int32_t est_height_mm; /* mm [0..1200] */
    int32_t imu_pitch_mrad; /* mrad [-1570..1570] */
    int32_t batt_voltage_mv; /* mV [36000..58800] */
    int32_t diag_fault_mask; /* mask [0..255] */
} uwrosv2_limx_limx_diagnostic_telemetry_t;
static inline uwrosv2_limx_limx_diagnostic_telemetry_t uwrosv2_limx_limx_diagnostic_telemetry_sample(void) {
    uwrosv2_limx_limx_diagnostic_telemetry_t r = { INT32_C(2), INT32_C(615), INT32_C(10), INT32_C(50400), INT32_C(0) };
    return r;
}
static inline int uwrosv2_limx_limx_diagnostic_telemetry_validate(const uwrosv2_limx_limx_diagnostic_telemetry_t *r) {
    if (!r) return 0;
    if (r->loco_mode_code < INT32_C(0) || r->loco_mode_code > INT32_C(5)) return 0;
    if (r->est_height_mm < INT32_C(0) || r->est_height_mm > INT32_C(1200)) return 0;
    if (r->imu_pitch_mrad < INT32_C(-1570) || r->imu_pitch_mrad > INT32_C(1570)) return 0;
    if (r->batt_voltage_mv < INT32_C(36000) || r->batt_voltage_mv > INT32_C(58800)) return 0;
    if (r->diag_fault_mask < INT32_C(0) || r->diag_fault_mask > INT32_C(255)) return 0;
    return 1;
}
static inline size_t uwrosv2_limx_limx_diagnostic_telemetry_encode(const uwrosv2_limx_limx_diagnostic_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_limx_limx_diagnostic_telemetry_validate(r)) return 0u;
    uwrosv2_limx_put_i32_le(out, INT32_C(1464996612));
    uwrosv2_limx_put_i32_le(out + 4u, r->loco_mode_code);
    uwrosv2_limx_put_i32_le(out + 8u, r->est_height_mm);
    uwrosv2_limx_put_i32_le(out + 12u, r->imu_pitch_mrad);
    uwrosv2_limx_put_i32_le(out + 16u, r->batt_voltage_mv);
    uwrosv2_limx_put_i32_le(out + 20u, r->diag_fault_mask);
    return 24u;
}
static inline int uwrosv2_limx_limx_diagnostic_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_limx_limx_diagnostic_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_limx_get_i32_le(data) != INT32_C(1464996612)) return 0;
    out->loco_mode_code = uwrosv2_limx_get_i32_le(data + 4u);
    out->est_height_mm = uwrosv2_limx_get_i32_le(data + 8u);
    out->imu_pitch_mrad = uwrosv2_limx_get_i32_le(data + 12u);
    out->batt_voltage_mv = uwrosv2_limx_get_i32_le(data + 16u);
    out->diag_fault_mask = uwrosv2_limx_get_i32_le(data + 20u);
    return uwrosv2_limx_limx_diagnostic_telemetry_validate(out);
}

/* LimxStandLifecycleClient: Transition PointFoot/Tron1 between Damping, Stand, and Walk (limxsdk::PointFoot::subscribeRobotCmd / switchMode) */
typedef struct {
    uwrosv2_limx_client_t *client;
    uint64_t next_seq;
} uwrosv2_limx_limx_stand_lifecycle_client_t;
static inline uwrosv2_limx_limx_stand_lifecycle_client_t uwrosv2_limx_limx_stand_lifecycle_client_init(uwrosv2_limx_client_t *client) {
    uwrosv2_limx_limx_stand_lifecycle_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_limx_limx_stand_lifecycle_client_switch_locomotion_mode(uwrosv2_limx_limx_stand_lifecycle_client_t *s, const uwrosv2_limx_limx_locomotion_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_limx_limx_locomotion_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_limx_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* LimxLowLevelMotorClient: Publish 1kHz motor angle, velocity, and feedforward torque (limxsdk::PointFoot::publishRobotCmd) */
typedef struct {
    uwrosv2_limx_client_t *client;
    uint64_t next_seq;
} uwrosv2_limx_limx_low_level_motor_client_t;
static inline uwrosv2_limx_limx_low_level_motor_client_t uwrosv2_limx_limx_low_level_motor_client_init(uwrosv2_limx_client_t *client) {
    uwrosv2_limx_limx_low_level_motor_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_limx_limx_low_level_motor_client_publish_robot_cmd(uwrosv2_limx_limx_low_level_motor_client_t *s, const uwrosv2_limx_limx_point_foot_motor_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_limx_limx_point_foot_motor_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_limx_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* LimxImuCalibrationClient: Configure LiDAR terrain height estimate grid and IMU calibration (limxsdk::msg::perception_msgs::HeightEstimateCmd) */
typedef struct {
    uwrosv2_limx_client_t *client;
    uint64_t next_seq;
} uwrosv2_limx_limx_imu_calibration_client_t;
static inline uwrosv2_limx_limx_imu_calibration_client_t uwrosv2_limx_limx_imu_calibration_client_init(uwrosv2_limx_client_t *client) {
    uwrosv2_limx_limx_imu_calibration_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_limx_limx_imu_calibration_client_trigger_perception_and_calib(uwrosv2_limx_limx_imu_calibration_client_t *s, const uwrosv2_limx_limx_sensor_calib_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_limx_limx_sensor_calib_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_limx_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* LimxDiagnosticTelemetryClient: Decode perception HeightEstimateResult, IMU, and fault diagnostics (limxsdk::msg::perception_msgs::HeightEstimateResult) */
typedef struct {
    uwrosv2_limx_client_t *client;
    uint64_t next_seq;
} uwrosv2_limx_limx_diagnostic_telemetry_client_t;
static inline uwrosv2_limx_limx_diagnostic_telemetry_client_t uwrosv2_limx_limx_diagnostic_telemetry_client_init(uwrosv2_limx_client_t *client) {
    uwrosv2_limx_limx_diagnostic_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_limx_limx_diagnostic_telemetry_client_decode_height_and_diag(uwrosv2_limx_limx_diagnostic_telemetry_client_t *s, const uwrosv2_limx_limx_diagnostic_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_limx_limx_diagnostic_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_limx_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_LIMX_NATIVE_GROUP_COUNT 2u
#define UWROSV2_LIMX_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_LIMX_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_LIMX_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_LIMX_MUJOCO_MODEL "xml/robot.xml"
#define UWROSV2_LIMX_MUJOCO_JOINT "hip_L_Joint"
#define UWROSV2_LIMX_MUJOCO_ACTUATOR "hip_L_Joint"
#define UWROSV2_LIMX_MUJOCO_ACTUATION "actuator"
#define UWROSV2_LIMX_MUJOCO_NQ 13u
#define UWROSV2_LIMX_MUJOCO_NV 12u
#define UWROSV2_LIMX_MUJOCO_NU 6u
#define UWROSV2_LIMX_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_LIMX_MUJOCO_DIRECT_POS_URAD INT64_C(164426)

static inline int uwrosv2_limx_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 35u) return 0;
    static const uint16_t slots[] = {
        0, 7, 0, 2, 14, 6, 8, 0, 4, 16, 11, 0, 5, 12, 13, 0,
        15, 0, 0, 9, 1, 0, 0, 0, 10, 0, 3, 0, 0, 0, 0, 0,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "PointFoot::getInstance", 22u },
        { "PointFoot::init", 15u },
        { "PointFoot::subscribeRobotState", 30u },
        { "PointFoot::publishRobotCmd", 26u },
        { "PointFoot::subscribeImuData", 27u },
        { "PointFoot::subscribeSensorJoy", 29u },
        { "PointFoot::subscribeDiagnosticValue", 35u },
        { "PointFoot::getMotorNumber", 25u },
        { "WheeledBiped::init", 18u },
        { "WheeledBiped::publishRobotCmd", 29u },
        { "WheeledBiped::subscribeRobotState", 33u },
        { "Humanoid::init", 14u },
        { "Humanoid::publishRobotCmd", 25u },
        { "Humanoid::subscribeRobotState", 29u },
        { "HeightEstimate::Subscribe", 25u },
        { "SafetyGuard::CheckLimits", 24u },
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
static inline int uwrosv2_limx_has_native_method(const char *name) {
    return name && uwrosv2_limx_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_limx_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",limxsdk,limxsdk::msg::perception_msgs,"
    };
    return uwrosv2_limx_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_limx_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_limx_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_limx_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_limx_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_limx_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_limx_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_limx_put_u64_le(out, seq);
    uwrosv2_limx_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_limx_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_limx_put_u64_le(out + 256u, abits);
    uwrosv2_limx_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_limx_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_limx_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_limx_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_limx_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
