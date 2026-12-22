/** Public agilex Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"
#include "chassis.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_AGILEX_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.agilex.v1"
#define UWROSV2_AGILEX_DEFAULT_VERSION UINT32_C(771)
#define UWROSV2_AGILEX_DEFAULT_PROFILE_ID UINT32_C(3566125322)
#define UWROSV2_AGILEX_HAS_PROFILE 1
#define UWROSV2_AGILEX_HAS_RT 0
#define UWROSV2_AGILEX_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_AGILEX_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_AGILEX_WIRE_TYPE_COUNT 20u
#define UWROSV2_AGILEX_PROFILE_COUNT 14u
#define UWROSV2_AGILEX_OFFICIAL_RECORD_COUNT 20u
#define UWROSV2_AGILEX_OFFICIAL_CONSTANT_COUNT 14u
#define UWROSV2_AGILEX_ROUTE_COUNT 89u
#define UWROSV2_AGILEX_ROUTE_SAMPLE_COUNT 16u
#define UWROSV2_AGILEX_FEEDBACK_ROUTE_COUNT 66u
#define UWROSV2_AGILEX_COMMAND_ROUTE_COUNT 23u
#define UWROSV2_AGILEX_RT_OP_COUNT 0u
#define UWROSV2_AGILEX_NATIVE_METHOD_COUNT 16u
#define UWROSV2_AGILEX_AGP_HEADER_LEN 24u
#define UWROSV2_AGILEX_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_AGILEX_PROFILE_BUNKER_ROS2_0_1_0 UINT32_C(4088204024)
#define UWROSV2_AGILEX_PROFILE_BUNKER_ROS_0_3_3 UINT32_C(1158266563)
#define UWROSV2_AGILEX_PROFILE_HUNTER_ROS2_0_0_0 UINT32_C(602953770)
#define UWROSV2_AGILEX_PROFILE_HUNTER_ROS_0_0_0 UINT32_C(2556491372)
#define UWROSV2_AGILEX_PROFILE_LIMO_ROS2_0_0_1 UINT32_C(1803409470)
#define UWROSV2_AGILEX_PROFILE_LIMO_ROS_0_0_0 UINT32_C(2011160489)
#define UWROSV2_AGILEX_PROFILE_RANGER_ROS2_0_0_1 UINT32_C(3843848140)
#define UWROSV2_AGILEX_PROFILE_RANGER_ROS_0_1_0 UINT32_C(1994716960)
#define UWROSV2_AGILEX_PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3 UINT32_C(3115481864)
#define UWROSV2_AGILEX_PROFILE_SCOUT_ROS2_0_1_0 UINT32_C(2966649747)
#define UWROSV2_AGILEX_PROFILE_SCOUT_ROS_0_3_3 UINT32_C(3566125322)
#define UWROSV2_AGILEX_PROFILE_TITAN_ROS_0_1_0 UINT32_C(371417601)
#define UWROSV2_AGILEX_PROFILE_TRACER_ROS2_0_1_0 UINT32_C(3984242740)
#define UWROSV2_AGILEX_PROFILE_TRACER_ROS_0_0_0 UINT32_C(1704217659)
#define UWROSV2_AGILEX_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 UINT32_C(330273489)
#define UWROSV2_AGILEX_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS UINT32_C(756478153)
#define UWROSV2_AGILEX_WIRE_TYPE_STD_MSGS_MSG_HEADER UINT32_C(1051438685)
#define UWROSV2_AGILEX_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE UINT32_C(1403995258)
#define UWROSV2_AGILEX_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS UINT32_C(1545351409)
#define UWROSV2_AGILEX_WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT UINT32_C(1571244019)
#define UWROSV2_AGILEX_WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE UINT32_C(1872740098)
#define UWROSV2_AGILEX_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE UINT32_C(1904982770)
#define UWROSV2_AGILEX_WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY UINT32_C(1939916691)
#define UWROSV2_AGILEX_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE UINT32_C(2430634955)
#define UWROSV2_AGILEX_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST UINT32_C(2728878210)
#define UWROSV2_AGILEX_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME UINT32_C(2749373673)
#define UWROSV2_AGILEX_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE UINT32_C(3246500489)
#define UWROSV2_AGILEX_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD UINT32_C(3284720527)
#define UWROSV2_AGILEX_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION UINT32_C(3542516987)
#define UWROSV2_AGILEX_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE UINT32_C(3617021779)
#define UWROSV2_AGILEX_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM UINT32_C(3634546013)
#define UWROSV2_AGILEX_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED UINT32_C(3741478445)
#define UWROSV2_AGILEX_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE UINT32_C(3772078606)
#define UWROSV2_AGILEX_WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS UINT32_C(4263365726)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH INT32_C(2)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF INT32_C(0)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON INT32_C(1)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM INT32_C(3)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT INT32_C(0)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR INT32_C(1)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT INT32_C(1)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT INT32_C(0)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT INT32_C(3)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT INT32_C(2)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL INT32_C(0)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP INT32_C(1)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC INT32_C(0)
#define UWROSV2_AGILEX_CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN INT32_C(1)

static const uint8_t uwrosv2_agilex_observation_template[44] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x60, 0x52, 0x40, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x20, 0x48, 0x40,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf8, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00
};

typedef struct {
    double soc;
    double battery_voltage;
    double battery_current;
    uint8_t alarm_status_1;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[44];
    size_t wire_size;
    size_t wire_positions[4];
} uwrosv2_agilex_observation_t;

static inline void uwrosv2_agilex_observation_init(uwrosv2_agilex_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->soc = 73.5;
    rec->battery_voltage = 48.25;
    rec->battery_current = -1.5;
    rec->alarm_status_1 = 2;
}
static inline uwrosv2_agilex_observation_t uwrosv2_agilex_observation_sample(void) {
    uwrosv2_agilex_observation_t rec;
    uwrosv2_agilex_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_agilex_observation_decode(const uint8_t *data, size_t size, uwrosv2_agilex_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[4];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)0u },
        { (size_t)2u, (size_t)0u },
        { (size_t)3u, (size_t)0u },
        { (size_t)5u, (size_t)0u },
    };
    uint64_t bits[4];
    if (!uwrosv2_obs_project_batch_at(data, size, 0u, uwrosv2_agilex_observation_layout, sizeof uwrosv2_agilex_observation_layout / sizeof uwrosv2_agilex_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    { const uint64_t w_ = (uint64_t)bits[0]; memcpy(&out->soc, &w_, sizeof w_); }
    { const uint64_t w_ = (uint64_t)bits[1]; memcpy(&out->battery_voltage, &w_, sizeof w_); }
    { const uint64_t w_ = (uint64_t)bits[2]; memcpy(&out->battery_current, &w_, sizeof w_); }
    out->alarm_status_1 = (uint8_t)bits[3];
    return 1;
}

static inline size_t uwrosv2_agilex_observation_encode(const uwrosv2_agilex_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_agilex_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 0u;
    if (at0 > n || 8u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 16u;
    if (at1 > n || 8u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 24u;
    if (at2 > n || 8u > n - at2) return 0u;
    size_t at3 = rec->wire_size ? rec->wire_positions[3] : 40u;
    if (at3 > n || 1u > n - at3) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_agilex_observation_template, n);
    {
        uint64_t _bits = 0; memcpy(&_bits, &(rec->soc), 8);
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
        uint64_t _bits = 0; memcpy(&_bits, &(rec->battery_voltage), 8);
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
    }
    {
        uint64_t _bits = 0; memcpy(&_bits, &(rec->battery_current), 8);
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
    }
    {
        out[at3] = (uint8_t)(rec->alarm_status_1);
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_agilex_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_agilex_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_agilex_client_t;

static inline uwrosv2_agilex_client_t uwrosv2_agilex_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_agilex_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_agilex_client_version(void) { return u2ros_agilex_version(); }
static inline uint32_t uwrosv2_agilex_client_profile(void) { return u2ros_agilex_profile(); }

static inline uint32_t uwrosv2_agilex_client_encode_wire_at(const uwrosv2_agilex_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_agilex_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_agilex_client_decode_wire_at(const uwrosv2_agilex_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_agilex_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_agilex_client_feedback_submit_at(const uwrosv2_agilex_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_agilex_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_agilex_client_feedback_take_at(const uwrosv2_agilex_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_agilex_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_agilex_client_command_submit_at(const uwrosv2_agilex_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_agilex_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_agilex_client_command_result_at(const uwrosv2_agilex_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_agilex_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_agilex_client_encode_wire(const uwrosv2_agilex_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_AGILEX_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_agilex_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_agilex_client_decode_wire(const uwrosv2_agilex_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_AGILEX_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_agilex_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_agilex_client_feedback_submit(const uwrosv2_agilex_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_agilex_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_agilex_client_feedback_take(const uwrosv2_agilex_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_agilex_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_agilex_client_command_submit(const uwrosv2_agilex_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_agilex_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_agilex_client_command_result(const uwrosv2_agilex_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_agilex_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_agilex_client_submit_command_seq(const uwrosv2_agilex_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_agilex_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_agilex_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_agilex_client_submit_feedback_seq(const uwrosv2_agilex_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_agilex_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_agilex_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_agilex_client_encode_observation_wire(const uwrosv2_agilex_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_agilex_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[44];
    size_t rlen = uwrosv2_agilex_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_agilex_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_agilex_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_agilex_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,scout_msgs/msg/ScoutBmsStatus,scout_msgs/msg/ScoutDriverState,scout_msgs/msg/ScoutLightCmd,scout_msgs/msg/ScoutLightState,scout_msgs/msg/ScoutMotorState,scout_msgs/msg/ScoutRsStatus,scout_msgs/msg/ScoutStatus,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,"
    };
    return uwrosv2_agilex_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_agilex_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,/bunker_status,/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/scout_light_control,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,"
    };
    return uwrosv2_agilex_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_agilex_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,"
    };
    static const char *const cmd_chunks[1] = {
        ",/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/cmd_vel,"
    };
    if (uwrosv2_agilex_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_agilex_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_agilex_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_agilex_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_agilex_agp_page_t;

static inline size_t uwrosv2_agilex_agp_encode_page(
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

static inline int uwrosv2_agilex_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_agilex_agp_page_t *out) {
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

/* Vendor Domain SDK: AgileX Scout/Hunter Chassis + Piper 6-DOF Arm SDK (6 DOF @ 200 Hz) */
#define UWROSV2_AGILEX_DOMAIN_DOF 6u
#define UWROSV2_AGILEX_DOMAIN_CONTROL_HZ 200u
#define UWROSV2_AGILEX_AGILEX_CTRL_IDLE INT32_C(0)
#define UWROSV2_AGILEX_AGILEX_CTRL_CAN INT32_C(1)
#define UWROSV2_AGILEX_AGILEX_CTRL_RC INT32_C(2)
#define UWROSV2_AGILEX_AGILEX_LIGHT_CONST_ON INT32_C(1)
#define UWROSV2_AGILEX_AGILEX_LIGHT_BREATH INT32_C(2)
#define UWROSV2_AGILEX_AGILEX_PARK_OFF INT32_C(0)
#define UWROSV2_AGILEX_AGILEX_PARK_ON INT32_C(1)
#define UWROSV2_AGILEX_AGILEX_GRIPPER_ENABLE INT32_C(1)

static inline void uwrosv2_agilex_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_agilex_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* AgilexChassisModeCmd: AgileX CAN command mode and parking brake configuration */
typedef struct {
    int32_t ctrl_mode_code; /* enum [0..3] */
    int32_t park_brake_flag; /* bool [0..1] */
    int32_t can_bus_idx; /* bus [0..3] */
    int32_t base_state_req; /* enum [0..4] */
    int32_t watchdog_ms; /* ms [20..2000] */
} uwrosv2_agilex_agilex_chassis_mode_cmd_t;
static inline uwrosv2_agilex_agilex_chassis_mode_cmd_t uwrosv2_agilex_agilex_chassis_mode_cmd_sample(void) {
    uwrosv2_agilex_agilex_chassis_mode_cmd_t r = { INT32_C(1), INT32_C(0), INT32_C(0), INT32_C(1), INT32_C(100) };
    return r;
}
static inline int uwrosv2_agilex_agilex_chassis_mode_cmd_validate(const uwrosv2_agilex_agilex_chassis_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->ctrl_mode_code < INT32_C(0) || r->ctrl_mode_code > INT32_C(3)) return 0;
    if (r->park_brake_flag < INT32_C(0) || r->park_brake_flag > INT32_C(1)) return 0;
    if (r->can_bus_idx < INT32_C(0) || r->can_bus_idx > INT32_C(3)) return 0;
    if (r->base_state_req < INT32_C(0) || r->base_state_req > INT32_C(4)) return 0;
    if (r->watchdog_ms < INT32_C(20) || r->watchdog_ms > INT32_C(2000)) return 0;
    return 1;
}
static inline size_t uwrosv2_agilex_agilex_chassis_mode_cmd_encode(const uwrosv2_agilex_agilex_chassis_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_agilex_agilex_chassis_mode_cmd_validate(r)) return 0u;
    uwrosv2_agilex_put_i32_le(out, INT32_C(1464992513));
    uwrosv2_agilex_put_i32_le(out + 4u, r->ctrl_mode_code);
    uwrosv2_agilex_put_i32_le(out + 8u, r->park_brake_flag);
    uwrosv2_agilex_put_i32_le(out + 12u, r->can_bus_idx);
    uwrosv2_agilex_put_i32_le(out + 16u, r->base_state_req);
    uwrosv2_agilex_put_i32_le(out + 20u, r->watchdog_ms);
    return 24u;
}
static inline int uwrosv2_agilex_agilex_chassis_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_agilex_agilex_chassis_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_agilex_get_i32_le(data) != INT32_C(1464992513)) return 0;
    out->ctrl_mode_code = uwrosv2_agilex_get_i32_le(data + 4u);
    out->park_brake_flag = uwrosv2_agilex_get_i32_le(data + 8u);
    out->can_bus_idx = uwrosv2_agilex_get_i32_le(data + 12u);
    out->base_state_req = uwrosv2_agilex_get_i32_le(data + 16u);
    out->watchdog_ms = uwrosv2_agilex_get_i32_le(data + 20u);
    return uwrosv2_agilex_agilex_chassis_mode_cmd_validate(out);
}

/* AgilexTwistArmCmd: Scout chassis SE2 twist or Piper 6-DOF joint setpoint */
typedef struct {
    int32_t drive_mode_code; /* enum [0..3] */
    int32_t arm_joint_idx; /* joint [0..5] */
    int32_t linear_x_mm_s; /* mm/s [-3000..3000] */
    int32_t angular_z_mrad_s; /* mrad/s [-2500..2500] */
    int32_t joint_pos_mrad; /* mrad [-3142..3142] */
} uwrosv2_agilex_agilex_twist_arm_cmd_t;
static inline uwrosv2_agilex_agilex_twist_arm_cmd_t uwrosv2_agilex_agilex_twist_arm_cmd_sample(void) {
    uwrosv2_agilex_agilex_twist_arm_cmd_t r = { INT32_C(1), INT32_C(0), INT32_C(600), INT32_C(300), INT32_C(420) };
    return r;
}
static inline int uwrosv2_agilex_agilex_twist_arm_cmd_validate(const uwrosv2_agilex_agilex_twist_arm_cmd_t *r) {
    if (!r) return 0;
    if (r->drive_mode_code < INT32_C(0) || r->drive_mode_code > INT32_C(3)) return 0;
    if (r->arm_joint_idx < INT32_C(0) || r->arm_joint_idx > INT32_C(5)) return 0;
    if (r->linear_x_mm_s < INT32_C(-3000) || r->linear_x_mm_s > INT32_C(3000)) return 0;
    if (r->angular_z_mrad_s < INT32_C(-2500) || r->angular_z_mrad_s > INT32_C(2500)) return 0;
    if (r->joint_pos_mrad < INT32_C(-3142) || r->joint_pos_mrad > INT32_C(3142)) return 0;
    return 1;
}
static inline size_t uwrosv2_agilex_agilex_twist_arm_cmd_encode(const uwrosv2_agilex_agilex_twist_arm_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_agilex_agilex_twist_arm_cmd_validate(r)) return 0u;
    uwrosv2_agilex_put_i32_le(out, INT32_C(1464992514));
    uwrosv2_agilex_put_i32_le(out + 4u, r->drive_mode_code);
    uwrosv2_agilex_put_i32_le(out + 8u, r->arm_joint_idx);
    uwrosv2_agilex_put_i32_le(out + 12u, r->linear_x_mm_s);
    uwrosv2_agilex_put_i32_le(out + 16u, r->angular_z_mrad_s);
    uwrosv2_agilex_put_i32_le(out + 20u, r->joint_pos_mrad);
    return 24u;
}
static inline int uwrosv2_agilex_agilex_twist_arm_cmd_decode(const uint8_t *data, size_t len, uwrosv2_agilex_agilex_twist_arm_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_agilex_get_i32_le(data) != INT32_C(1464992514)) return 0;
    out->drive_mode_code = uwrosv2_agilex_get_i32_le(data + 4u);
    out->arm_joint_idx = uwrosv2_agilex_get_i32_le(data + 8u);
    out->linear_x_mm_s = uwrosv2_agilex_get_i32_le(data + 12u);
    out->angular_z_mrad_s = uwrosv2_agilex_get_i32_le(data + 16u);
    out->joint_pos_mrad = uwrosv2_agilex_get_i32_le(data + 20u);
    return uwrosv2_agilex_agilex_twist_arm_cmd_validate(out);
}

/* AgilexPiperGripperCmd: Piper end-effector width and front/rear lighting control */
typedef struct {
    int32_t gripper_enable_flag; /* bool [0..1] */
    int32_t stroke_um; /* um [0..70000] */
    int32_t effort_mn; /* mN [500..50000] */
    int32_t light_mode_code; /* enum [0..3] */
    int32_t light_pct; /* pct [0..100] */
} uwrosv2_agilex_agilex_piper_gripper_cmd_t;
static inline uwrosv2_agilex_agilex_piper_gripper_cmd_t uwrosv2_agilex_agilex_piper_gripper_cmd_sample(void) {
    uwrosv2_agilex_agilex_piper_gripper_cmd_t r = { INT32_C(1), INT32_C(35000), INT32_C(15000), INT32_C(1), INT32_C(80) };
    return r;
}
static inline int uwrosv2_agilex_agilex_piper_gripper_cmd_validate(const uwrosv2_agilex_agilex_piper_gripper_cmd_t *r) {
    if (!r) return 0;
    if (r->gripper_enable_flag < INT32_C(0) || r->gripper_enable_flag > INT32_C(1)) return 0;
    if (r->stroke_um < INT32_C(0) || r->stroke_um > INT32_C(70000)) return 0;
    if (r->effort_mn < INT32_C(500) || r->effort_mn > INT32_C(50000)) return 0;
    if (r->light_mode_code < INT32_C(0) || r->light_mode_code > INT32_C(3)) return 0;
    if (r->light_pct < INT32_C(0) || r->light_pct > INT32_C(100)) return 0;
    return 1;
}
static inline size_t uwrosv2_agilex_agilex_piper_gripper_cmd_encode(const uwrosv2_agilex_agilex_piper_gripper_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_agilex_agilex_piper_gripper_cmd_validate(r)) return 0u;
    uwrosv2_agilex_put_i32_le(out, INT32_C(1464992515));
    uwrosv2_agilex_put_i32_le(out + 4u, r->gripper_enable_flag);
    uwrosv2_agilex_put_i32_le(out + 8u, r->stroke_um);
    uwrosv2_agilex_put_i32_le(out + 12u, r->effort_mn);
    uwrosv2_agilex_put_i32_le(out + 16u, r->light_mode_code);
    uwrosv2_agilex_put_i32_le(out + 20u, r->light_pct);
    return 24u;
}
static inline int uwrosv2_agilex_agilex_piper_gripper_cmd_decode(const uint8_t *data, size_t len, uwrosv2_agilex_agilex_piper_gripper_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_agilex_get_i32_le(data) != INT32_C(1464992515)) return 0;
    out->gripper_enable_flag = uwrosv2_agilex_get_i32_le(data + 4u);
    out->stroke_um = uwrosv2_agilex_get_i32_le(data + 8u);
    out->effort_mn = uwrosv2_agilex_get_i32_le(data + 12u);
    out->light_mode_code = uwrosv2_agilex_get_i32_le(data + 16u);
    out->light_pct = uwrosv2_agilex_get_i32_le(data + 20u);
    return uwrosv2_agilex_agilex_piper_gripper_cmd_validate(out);
}

/* AgilexPlatformTelemetry: Scout BMS battery voltage, chassis velocity, and Piper feedback */
typedef struct {
    int32_t ctrl_mode_code; /* enum [0..3] */
    int32_t bms_voltage_mv; /* mV [20000..30500] */
    int32_t bms_current_ma; /* mA [-50000..50000] */
    int32_t meas_vel_mm_s; /* mm/s [-3000..3000] */
    int32_t fault_code_word; /* mask [0..65535] */
} uwrosv2_agilex_agilex_platform_telemetry_t;
static inline uwrosv2_agilex_agilex_platform_telemetry_t uwrosv2_agilex_agilex_platform_telemetry_sample(void) {
    uwrosv2_agilex_agilex_platform_telemetry_t r = { INT32_C(1), INT32_C(26400), INT32_C(3200), INT32_C(595), INT32_C(0) };
    return r;
}
static inline int uwrosv2_agilex_agilex_platform_telemetry_validate(const uwrosv2_agilex_agilex_platform_telemetry_t *r) {
    if (!r) return 0;
    if (r->ctrl_mode_code < INT32_C(0) || r->ctrl_mode_code > INT32_C(3)) return 0;
    if (r->bms_voltage_mv < INT32_C(20000) || r->bms_voltage_mv > INT32_C(30500)) return 0;
    if (r->bms_current_ma < INT32_C(-50000) || r->bms_current_ma > INT32_C(50000)) return 0;
    if (r->meas_vel_mm_s < INT32_C(-3000) || r->meas_vel_mm_s > INT32_C(3000)) return 0;
    if (r->fault_code_word < INT32_C(0) || r->fault_code_word > INT32_C(65535)) return 0;
    return 1;
}
static inline size_t uwrosv2_agilex_agilex_platform_telemetry_encode(const uwrosv2_agilex_agilex_platform_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_agilex_agilex_platform_telemetry_validate(r)) return 0u;
    uwrosv2_agilex_put_i32_le(out, INT32_C(1464992516));
    uwrosv2_agilex_put_i32_le(out + 4u, r->ctrl_mode_code);
    uwrosv2_agilex_put_i32_le(out + 8u, r->bms_voltage_mv);
    uwrosv2_agilex_put_i32_le(out + 12u, r->bms_current_ma);
    uwrosv2_agilex_put_i32_le(out + 16u, r->meas_vel_mm_s);
    uwrosv2_agilex_put_i32_le(out + 20u, r->fault_code_word);
    return 24u;
}
static inline int uwrosv2_agilex_agilex_platform_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_agilex_agilex_platform_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_agilex_get_i32_le(data) != INT32_C(1464992516)) return 0;
    out->ctrl_mode_code = uwrosv2_agilex_get_i32_le(data + 4u);
    out->bms_voltage_mv = uwrosv2_agilex_get_i32_le(data + 8u);
    out->bms_current_ma = uwrosv2_agilex_get_i32_le(data + 12u);
    out->meas_vel_mm_s = uwrosv2_agilex_get_i32_le(data + 16u);
    out->fault_code_word = uwrosv2_agilex_get_i32_le(data + 20u);
    return uwrosv2_agilex_agilex_platform_telemetry_validate(out);
}

/* AgilexChassisModeClient: Switch AgileX mobile base & Piper arm into CAN command mode (scout_msgs::ScoutControlMode / PiperEnable) */
typedef struct {
    uwrosv2_agilex_client_t *client;
    uint64_t next_seq;
} uwrosv2_agilex_agilex_chassis_mode_client_t;
static inline uwrosv2_agilex_agilex_chassis_mode_client_t uwrosv2_agilex_agilex_chassis_mode_client_init(uwrosv2_agilex_client_t *client) {
    uwrosv2_agilex_agilex_chassis_mode_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_agilex_agilex_chassis_mode_client_enable_can_control_mode(uwrosv2_agilex_agilex_chassis_mode_client_t *s, const uwrosv2_agilex_agilex_chassis_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_agilex_agilex_chassis_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_agilex_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* AgilexMobilityArmClient: Command chassis linear/angular twist or Piper arm joint targets (scout_msgs::ScoutMotion / PiperJointCtrl) */
typedef struct {
    uwrosv2_agilex_client_t *client;
    uint64_t next_seq;
} uwrosv2_agilex_agilex_mobility_arm_client_t;
static inline uwrosv2_agilex_agilex_mobility_arm_client_t uwrosv2_agilex_agilex_mobility_arm_client_init(uwrosv2_agilex_client_t *client) {
    uwrosv2_agilex_agilex_mobility_arm_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_agilex_agilex_mobility_arm_client_send_motion_twist_or_joint(uwrosv2_agilex_agilex_mobility_arm_client_t *s, const uwrosv2_agilex_agilex_twist_arm_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_agilex_agilex_twist_arm_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_agilex_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* AgilexPiperGripperClient: Drive Piper end-effector stroke/effort and Scout LED lights (scout_msgs::ScoutLightCmd / PiperGripperCtrl) */
typedef struct {
    uwrosv2_agilex_client_t *client;
    uint64_t next_seq;
} uwrosv2_agilex_agilex_piper_gripper_client_t;
static inline uwrosv2_agilex_agilex_piper_gripper_client_t uwrosv2_agilex_agilex_piper_gripper_client_init(uwrosv2_agilex_client_t *client) {
    uwrosv2_agilex_agilex_piper_gripper_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_agilex_agilex_piper_gripper_client_set_gripper_and_lights(uwrosv2_agilex_agilex_piper_gripper_client_t *s, const uwrosv2_agilex_agilex_piper_gripper_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_agilex_agilex_piper_gripper_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_agilex_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* AgilexPlatformTelemetryClient: Decode battery pack voltage, current, velocity, and fault flags (scout_msgs::ScoutBmsStatus) */
typedef struct {
    uwrosv2_agilex_client_t *client;
    uint64_t next_seq;
} uwrosv2_agilex_agilex_platform_telemetry_client_t;
static inline uwrosv2_agilex_agilex_platform_telemetry_client_t uwrosv2_agilex_agilex_platform_telemetry_client_init(uwrosv2_agilex_client_t *client) {
    uwrosv2_agilex_agilex_platform_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_agilex_agilex_platform_telemetry_client_decode_bms_and_motion(uwrosv2_agilex_agilex_platform_telemetry_client_t *s, const uwrosv2_agilex_agilex_platform_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_agilex_agilex_platform_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_agilex_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_AGILEX_NATIVE_GROUP_COUNT 3u
#define UWROSV2_AGILEX_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_AGILEX_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_AGILEX_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_AGILEX_MUJOCO_MODEL "scene.xml"
#define UWROSV2_AGILEX_MUJOCO_JOINT "joint1"
#define UWROSV2_AGILEX_MUJOCO_ACTUATOR "joint1"
#define UWROSV2_AGILEX_MUJOCO_ACTUATION "actuator"
#define UWROSV2_AGILEX_MUJOCO_NQ 8u
#define UWROSV2_AGILEX_MUJOCO_NV 8u
#define UWROSV2_AGILEX_MUJOCO_NU 7u
#define UWROSV2_AGILEX_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_AGILEX_MUJOCO_DIRECT_POS_URAD INT64_C(-1698)

static inline int uwrosv2_agilex_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 32u) return 0;
    static const uint16_t slots[] = {
        0, 0, 0, 0, 0, 14, 0, 9, 16, 4, 1, 0, 0, 5, 8, 10,
        11, 15, 0, 0, 6, 12, 0, 3, 7, 0, 13, 0, 0, 0, 2, 0,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "ScoutBase::Connect", 18u },
        { "ScoutBase::EnableCommandedMode", 30u },
        { "ScoutBase::SetMotionCommand", 27u },
        { "ScoutBase::SetLightCommand", 26u },
        { "ScoutBase::GetRobotState", 24u },
        { "ScoutBase::GetActuatorState", 27u },
        { "ScoutBase::GetBmsStatus", 23u },
        { "ScoutBase::ResetErrorStatus", 27u },
        { "PiperInterface::EnableArm", 25u },
        { "PiperInterface::DisableArm", 26u },
        { "PiperInterface::JointCtrl", 25u },
        { "PiperInterface::EndPoseCtrl", 27u },
        { "PiperInterface::GripperCtrl", 27u },
        { "PiperInterface::EmergencyStop", 29u },
        { "PiperInterface::GetArmStatus", 28u },
        { "PiperInterface::GetJointFeedback", 32u },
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
static inline int uwrosv2_agilex_has_native_method(const char *name) {
    return name && uwrosv2_agilex_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_agilex_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",scout_msgs,piper_msgs,ugv_sdk,"
    };
    return uwrosv2_agilex_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_agilex_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_agilex_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_agilex_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_agilex_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_agilex_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_agilex_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_agilex_put_u64_le(out, seq);
    uwrosv2_agilex_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_agilex_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_agilex_put_u64_le(out + 256u, abits);
    uwrosv2_agilex_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_agilex_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_agilex_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_agilex_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_agilex_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
