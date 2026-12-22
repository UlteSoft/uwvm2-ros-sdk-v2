/** Public booster Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_BOOSTER_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.booster.v1"
#define UWROSV2_BOOSTER_DEFAULT_VERSION UINT32_C(0)
#define UWROSV2_BOOSTER_DEFAULT_PROFILE_ID UINT32_C(1381128135)
#define UWROSV2_BOOSTER_HAS_PROFILE 1
#define UWROSV2_BOOSTER_HAS_RT 0
#define UWROSV2_BOOSTER_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_BOOSTER_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_BOOSTER_WIRE_TYPE_COUNT 44u
#define UWROSV2_BOOSTER_PROFILE_COUNT 3u
#define UWROSV2_BOOSTER_OFFICIAL_RECORD_COUNT 44u
#define UWROSV2_BOOSTER_OFFICIAL_CONSTANT_COUNT 22u
#define UWROSV2_BOOSTER_ROUTE_COUNT 256u
#define UWROSV2_BOOSTER_ROUTE_SAMPLE_COUNT 16u
#define UWROSV2_BOOSTER_FEEDBACK_ROUTE_COUNT 77u
#define UWROSV2_BOOSTER_COMMAND_ROUTE_COUNT 179u
#define UWROSV2_BOOSTER_RT_OP_COUNT 0u
#define UWROSV2_BOOSTER_NATIVE_METHOD_COUNT 16u
#define UWROSV2_BOOSTER_AGP_HEADER_LEN 24u
#define UWROSV2_BOOSTER_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_BOOSTER_PROFILE_DDS_0_1_0 UINT32_C(2156572553)
#define UWROSV2_BOOSTER_PROFILE_ROBOCUP_0_0_0 UINT32_C(3719475107)
#define UWROSV2_BOOSTER_PROFILE_ROS2_0_0_0 UINT32_C(1381128135)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER UINT32_C(133884411)
#define UWROSV2_BOOSTER_WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE UINT32_C(232456162)
#define UWROSV2_BOOSTER_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 UINT32_C(330273489)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG UINT32_C(921379441)
#define UWROSV2_BOOSTER_WIRE_TYPE_STD_MSGS_MSG_HEADER UINT32_C(1051438685)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE UINT32_C(1212298560)
#define UWROSV2_BOOSTER_WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO UINT32_C(1264000006)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND UINT32_C(1328383740)
#define UWROSV2_BOOSTER_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE UINT32_C(1403995258)
#define UWROSV2_BOOSTER_WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 UINT32_C(1505041768)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG UINT32_C(1539807115)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE UINT32_C(1566055396)
#define UWROSV2_BOOSTER_WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT UINT32_C(1571244019)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD UINT32_C(1574650312)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE UINT32_C(1590628540)
#define UWROSV2_BOOSTER_WIRE_TYPE_SENSOR_MSGS_MSG_IMU UINT32_C(1719955074)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD UINT32_C(1741710169)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG UINT32_C(1759816953)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID UINT32_C(1794595277)
#define UWROSV2_BOOSTER_WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE UINT32_C(1872740098)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS UINT32_C(1896550415)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE UINT32_C(1912194301)
#define UWROSV2_BOOSTER_WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY UINT32_C(1939916691)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS UINT32_C(2035415419)
#define UWROSV2_BOOSTER_WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST UINT32_C(2356305858)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST UINT32_C(2423911084)
#define UWROSV2_BOOSTER_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE UINT32_C(2430634955)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG UINT32_C(2625770875)
#define UWROSV2_BOOSTER_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST UINT32_C(2728878210)
#define UWROSV2_BOOSTER_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME UINT32_C(2749373673)
#define UWROSV2_BOOSTER_WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE UINT32_C(2818941008)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST UINT32_C(2949663358)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG UINT32_C(3202059037)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE UINT32_C(3345205692)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM UINT32_C(3398891788)
#define UWROSV2_BOOSTER_WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD UINT32_C(3512663715)
#define UWROSV2_BOOSTER_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION UINT32_C(3542516987)
#define UWROSV2_BOOSTER_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE UINT32_C(3617021779)
#define UWROSV2_BOOSTER_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM UINT32_C(3634546013)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE UINT32_C(3714408117)
#define UWROSV2_BOOSTER_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED UINT32_C(3741478445)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE UINT32_C(3785134926)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE UINT32_C(3951959874)
#define UWROSV2_BOOSTER_WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG UINT32_C(4207518768)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK INT32_C(1)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END INT32_C(1)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD INT32_C(0)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START INT32_C(1)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN INT32_C(0)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP INT32_C(1)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK INT32_C(0)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK INT32_C(0)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN INT32_C(2)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING INT32_C(1)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP INT32_C(3)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY INT32_C(0)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL INT32_C(0)
#define UWROSV2_BOOSTER_CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL INT32_C(1)
#define UWROSV2_BOOSTER_CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 INT32_C(7)
#define UWROSV2_BOOSTER_CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 INT32_C(8)
#define UWROSV2_BOOSTER_CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 INT32_C(3)
#define UWROSV2_BOOSTER_CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 INT32_C(5)
#define UWROSV2_BOOSTER_CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 INT32_C(1)
#define UWROSV2_BOOSTER_CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 INT32_C(4)
#define UWROSV2_BOOSTER_CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 INT32_C(6)
#define UWROSV2_BOOSTER_CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 INT32_C(2)

#if defined(__wasm__)
# define U2ROS_BOOSTER_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.booster.v1"), import_name(name)))
#else
# define U2ROS_BOOSTER_IMPORT(name)
#endif
U2ROS_BOOSTER_IMPORT("version") uint32_t u2ros_booster_version(void);
U2ROS_BOOSTER_IMPORT("profile") uint32_t u2ros_booster_profile(void);
U2ROS_BOOSTER_IMPORT("wire.decode") uint32_t u2ros_booster_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_BOOSTER_IMPORT("wire.encode") uint32_t u2ros_booster_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_BOOSTER_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_BOOSTER_IO(name, symbol) U2ROS_BOOSTER_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_BOOSTER_IO("feedback.submit", u2ros_booster_feedback_submit);
U2ROS_BOOSTER_IO("feedback.take", u2ros_booster_feedback_take);
U2ROS_BOOSTER_IO("command.submit", u2ros_booster_command_submit);
U2ROS_BOOSTER_IO("command.result", u2ros_booster_command_result);
#undef U2ROS_BOOSTER_IO
#undef U2ROS_BOOSTER_IMPORT

static const uint8_t uwrosv2_booster_observation_template[40] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0xbf,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1c, 0x41,
    0x00, 0x00, 0x00, 0x00
};

typedef struct {
    float rpy;
    float gyro;
    float acc;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[43];
    size_t wire_size;
    size_t wire_positions[3];
} uwrosv2_booster_observation_t;

static inline void uwrosv2_booster_observation_init(uwrosv2_booster_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->rpy = 0.25f;
    rec->gyro = -1.5f;
    rec->acc = 9.75f;
}
static inline uwrosv2_booster_observation_t uwrosv2_booster_observation_sample(void) {
    uwrosv2_booster_observation_t rec;
    uwrosv2_booster_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_booster_observation_decode(const uint8_t *data, size_t size, uwrosv2_booster_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[3];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)1u },
        { (size_t)1u, (size_t)1u },
        { (size_t)2u, (size_t)1u },
    };
    uint64_t bits[3];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_booster_observation_layout, sizeof uwrosv2_booster_observation_layout / sizeof uwrosv2_booster_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    { const uint32_t w_ = (uint32_t)bits[0]; memcpy(&out->rpy, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[1]; memcpy(&out->gyro, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[2]; memcpy(&out->acc, &w_, sizeof w_); }
    return 1;
}

static inline size_t uwrosv2_booster_observation_encode(const uwrosv2_booster_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_booster_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 8u;
    if (at0 > n || 4u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 20u;
    if (at1 > n || 4u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 32u;
    if (at2 > n || 4u > n - at2) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_booster_observation_template, n);
    int flip = n >= 4u && out[1] == 0u;
    {
        uint32_t _bits = 0; memcpy(&_bits, &(rec->rpy), 4);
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
        uint32_t _bits = 0; memcpy(&_bits, &(rec->gyro), 4);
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
        uint32_t _bits = 0; memcpy(&_bits, &(rec->acc), 4);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at2]), &_bits, 4u);
        #else
        (&(out[at2]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at2]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at2]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at2]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
        if (flip) for (size_t j = 0; j < 2u; ++j) {
            uint8_t t = out[at2 + j];
            out[at2 + j] = out[at2 + 3u - j];
            out[at2 + 3u - j] = t;
        }
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_booster_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_booster_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_booster_client_t;

static inline uwrosv2_booster_client_t uwrosv2_booster_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_booster_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_booster_client_version(void) { return u2ros_booster_version(); }
static inline uint32_t uwrosv2_booster_client_profile(void) { return u2ros_booster_profile(); }

static inline uint32_t uwrosv2_booster_client_encode_wire_at(const uwrosv2_booster_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_booster_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_booster_client_decode_wire_at(const uwrosv2_booster_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_booster_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_booster_client_feedback_submit_at(const uwrosv2_booster_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_booster_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_booster_client_feedback_take_at(const uwrosv2_booster_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_booster_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_booster_client_command_submit_at(const uwrosv2_booster_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_booster_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_booster_client_command_result_at(const uwrosv2_booster_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_booster_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_booster_client_encode_wire(const uwrosv2_booster_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_BOOSTER_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_booster_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_booster_client_decode_wire(const uwrosv2_booster_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_BOOSTER_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_booster_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_booster_client_feedback_submit(const uwrosv2_booster_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_booster_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_booster_client_feedback_take(const uwrosv2_booster_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_booster_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_booster_client_command_submit(const uwrosv2_booster_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_booster_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_booster_client_command_result(const uwrosv2_booster_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_booster_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_booster_client_submit_command_seq(const uwrosv2_booster_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_booster_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_booster_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_booster_client_submit_feedback_seq(const uwrosv2_booster_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_booster_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_booster_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_booster_client_encode_observation_wire(const uwrosv2_booster_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_booster_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[43];
    size_t rlen = uwrosv2_booster_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_booster_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_booster_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_booster_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",booster_interface/msg/BoosterApiReqMsg,booster_interface/msg/BoosterApiRespMsg,booster_interface/msg/ButtonEventMsg,booster_interface/msg/FallDownState,booster_interface/msg/HandActionStatus,booster_interface/msg/HandCommand,booster_interface/msg/HandDdsMsg,booster_interface/msg/HandParam,booster_interface/msg/ImuState,booster_interface/msg/LowCmd,booster_interface/msg/LowState,booster_interface/msg/MotorCmd,booster_interface/msg/MotorState,booster_interface/msg/Odometer,booster_interface/msg/ProneBodyControlStatus,booster_interface/msg/RawBytesMsg,booster_interface/msg/RemoteControllerState,booster_interface/msg/RobotReplayTrajID,booster_interface/msg/RobotStatesMsg,booster_interface/msg/Subtitle,booster_interface/srv/AgentService_Request,booster_interface/srv/AgentService_Response,booster_interface/srv/RpcService_Request,booster_interface/srv/RpcService_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,"
    };
    return uwrosv2_booster_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_booster_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,/CameraApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/booster_rpc_service,/booster_rpc_service,/booster_rpc_service,"
    };
    return uwrosv2_booster_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_booster_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,"
    };
    static const char *const cmd_chunks[1] = {
        ",/CameraApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/booster_rpc_service,"
    };
    if (uwrosv2_booster_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_booster_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_booster_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_booster_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_booster_agp_page_t;

static inline size_t uwrosv2_booster_agp_encode_page(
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

static inline int uwrosv2_booster_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_booster_agp_page_t *out) {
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

/* Vendor Domain SDK: Booster Robotics B1/T1 Humanoid SDK (23 DOF @ 500 Hz) */
#define UWROSV2_BOOSTER_DOMAIN_DOF 23u
#define UWROSV2_BOOSTER_DOMAIN_CONTROL_HZ 500u
#define UWROSV2_BOOSTER_BOOSTER_MODE_DAMPING INT32_C(0)
#define UWROSV2_BOOSTER_BOOSTER_MODE_PREPARE INT32_C(1)
#define UWROSV2_BOOSTER_BOOSTER_MODE_WALKING INT32_C(2)
#define UWROSV2_BOOSTER_BOOSTER_MODE_CUSTOM INT32_C(3)
#define UWROSV2_BOOSTER_BOOSTER_HAND_LEFT INT32_C(0)
#define UWROSV2_BOOSTER_BOOSTER_HAND_RIGHT INT32_C(1)
#define UWROSV2_BOOSTER_BOOSTER_LED_READY INT32_C(2)
#define UWROSV2_BOOSTER_BOOSTER_SUBTITLE_EN INT32_C(1)

static inline void uwrosv2_booster_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_booster_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* BoosterLocoModeCmd: Booster locomotion FSM mode and fall-recovery command */
typedef struct {
    int32_t loco_mode_code; /* enum [0..5] */
    int32_t prepare_height_mm; /* mm [200..900] */
    int32_t gait_enable_bit; /* bool [0..1] */
    int32_t recover_trigger_bit; /* bool [0..1] */
    int32_t api_token_id; /* id [1000..9999] */
} uwrosv2_booster_booster_loco_mode_cmd_t;
static inline uwrosv2_booster_booster_loco_mode_cmd_t uwrosv2_booster_booster_loco_mode_cmd_sample(void) {
    uwrosv2_booster_booster_loco_mode_cmd_t r = { INT32_C(2), INT32_C(680), INT32_C(1), INT32_C(0), INT32_C(2001) };
    return r;
}
static inline int uwrosv2_booster_booster_loco_mode_cmd_validate(const uwrosv2_booster_booster_loco_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->loco_mode_code < INT32_C(0) || r->loco_mode_code > INT32_C(5)) return 0;
    if (r->prepare_height_mm < INT32_C(200) || r->prepare_height_mm > INT32_C(900)) return 0;
    if (r->gait_enable_bit < INT32_C(0) || r->gait_enable_bit > INT32_C(1)) return 0;
    if (r->recover_trigger_bit < INT32_C(0) || r->recover_trigger_bit > INT32_C(1)) return 0;
    if (r->api_token_id < INT32_C(1000) || r->api_token_id > INT32_C(9999)) return 0;
    return 1;
}
static inline size_t uwrosv2_booster_booster_loco_mode_cmd_encode(const uwrosv2_booster_booster_loco_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_booster_booster_loco_mode_cmd_validate(r)) return 0u;
    uwrosv2_booster_put_i32_le(out, INT32_C(1464992769));
    uwrosv2_booster_put_i32_le(out + 4u, r->loco_mode_code);
    uwrosv2_booster_put_i32_le(out + 8u, r->prepare_height_mm);
    uwrosv2_booster_put_i32_le(out + 12u, r->gait_enable_bit);
    uwrosv2_booster_put_i32_le(out + 16u, r->recover_trigger_bit);
    uwrosv2_booster_put_i32_le(out + 20u, r->api_token_id);
    return 24u;
}
static inline int uwrosv2_booster_booster_loco_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_booster_booster_loco_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_booster_get_i32_le(data) != INT32_C(1464992769)) return 0;
    out->loco_mode_code = uwrosv2_booster_get_i32_le(data + 4u);
    out->prepare_height_mm = uwrosv2_booster_get_i32_le(data + 8u);
    out->gait_enable_bit = uwrosv2_booster_get_i32_le(data + 12u);
    out->recover_trigger_bit = uwrosv2_booster_get_i32_le(data + 16u);
    out->api_token_id = uwrosv2_booster_get_i32_le(data + 20u);
    return uwrosv2_booster_booster_loco_mode_cmd_validate(out);
}

/* BoosterLowMotorCmd: 500Hz Booster low-level motor PD+torque command */
typedef struct {
    int32_t motor_slot_idx; /* joint [0..22] */
    int32_t pos_q_mrad; /* mrad [-3142..3142] */
    int32_t vel_dq_mrad_s; /* mrad/s [-8000..8000] */
    int32_t kp_gain_milli; /* mNm/rad [0..500000] */
    int32_t kd_gain_milli; /* mNms/rad [0..50000] */
} uwrosv2_booster_booster_low_motor_cmd_t;
static inline uwrosv2_booster_booster_low_motor_cmd_t uwrosv2_booster_booster_low_motor_cmd_sample(void) {
    uwrosv2_booster_booster_low_motor_cmd_t r = { INT32_C(4), INT32_C(350), INT32_C(900), INT32_C(45000), INT32_C(2500) };
    return r;
}
static inline int uwrosv2_booster_booster_low_motor_cmd_validate(const uwrosv2_booster_booster_low_motor_cmd_t *r) {
    if (!r) return 0;
    if (r->motor_slot_idx < INT32_C(0) || r->motor_slot_idx > INT32_C(22)) return 0;
    if (r->pos_q_mrad < INT32_C(-3142) || r->pos_q_mrad > INT32_C(3142)) return 0;
    if (r->vel_dq_mrad_s < INT32_C(-8000) || r->vel_dq_mrad_s > INT32_C(8000)) return 0;
    if (r->kp_gain_milli < INT32_C(0) || r->kp_gain_milli > INT32_C(500000)) return 0;
    if (r->kd_gain_milli < INT32_C(0) || r->kd_gain_milli > INT32_C(50000)) return 0;
    return 1;
}
static inline size_t uwrosv2_booster_booster_low_motor_cmd_encode(const uwrosv2_booster_booster_low_motor_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_booster_booster_low_motor_cmd_validate(r)) return 0u;
    uwrosv2_booster_put_i32_le(out, INT32_C(1464992770));
    uwrosv2_booster_put_i32_le(out + 4u, r->motor_slot_idx);
    uwrosv2_booster_put_i32_le(out + 8u, r->pos_q_mrad);
    uwrosv2_booster_put_i32_le(out + 12u, r->vel_dq_mrad_s);
    uwrosv2_booster_put_i32_le(out + 16u, r->kp_gain_milli);
    uwrosv2_booster_put_i32_le(out + 20u, r->kd_gain_milli);
    return 24u;
}
static inline int uwrosv2_booster_booster_low_motor_cmd_decode(const uint8_t *data, size_t len, uwrosv2_booster_booster_low_motor_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_booster_get_i32_le(data) != INT32_C(1464992770)) return 0;
    out->motor_slot_idx = uwrosv2_booster_get_i32_le(data + 4u);
    out->pos_q_mrad = uwrosv2_booster_get_i32_le(data + 8u);
    out->vel_dq_mrad_s = uwrosv2_booster_get_i32_le(data + 12u);
    out->kp_gain_milli = uwrosv2_booster_get_i32_le(data + 16u);
    out->kd_gain_milli = uwrosv2_booster_get_i32_le(data + 20u);
    return uwrosv2_booster_booster_low_motor_cmd_validate(out);
}

/* BoosterHeadHandAuxCmd: Booster head pitch/yaw, dexterous hand, and status LED */
typedef struct {
    int32_t hand_side_code; /* side [0..1] */
    int32_t head_pitch_mrad; /* mrad [-600..600] */
    int32_t head_yaw_mrad; /* mrad [-1200..1200] */
    int32_t hand_close_permille; /* 0.1% [0..1000] */
    int32_t led_pattern_code; /* enum [0..7] */
} uwrosv2_booster_booster_head_hand_aux_cmd_t;
static inline uwrosv2_booster_booster_head_hand_aux_cmd_t uwrosv2_booster_booster_head_hand_aux_cmd_sample(void) {
    uwrosv2_booster_booster_head_hand_aux_cmd_t r = { INT32_C(0), INT32_C(150), INT32_C(-100), INT32_C(500), INT32_C(2) };
    return r;
}
static inline int uwrosv2_booster_booster_head_hand_aux_cmd_validate(const uwrosv2_booster_booster_head_hand_aux_cmd_t *r) {
    if (!r) return 0;
    if (r->hand_side_code < INT32_C(0) || r->hand_side_code > INT32_C(1)) return 0;
    if (r->head_pitch_mrad < INT32_C(-600) || r->head_pitch_mrad > INT32_C(600)) return 0;
    if (r->head_yaw_mrad < INT32_C(-1200) || r->head_yaw_mrad > INT32_C(1200)) return 0;
    if (r->hand_close_permille < INT32_C(0) || r->hand_close_permille > INT32_C(1000)) return 0;
    if (r->led_pattern_code < INT32_C(0) || r->led_pattern_code > INT32_C(7)) return 0;
    return 1;
}
static inline size_t uwrosv2_booster_booster_head_hand_aux_cmd_encode(const uwrosv2_booster_booster_head_hand_aux_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_booster_booster_head_hand_aux_cmd_validate(r)) return 0u;
    uwrosv2_booster_put_i32_le(out, INT32_C(1464992771));
    uwrosv2_booster_put_i32_le(out + 4u, r->hand_side_code);
    uwrosv2_booster_put_i32_le(out + 8u, r->head_pitch_mrad);
    uwrosv2_booster_put_i32_le(out + 12u, r->head_yaw_mrad);
    uwrosv2_booster_put_i32_le(out + 16u, r->hand_close_permille);
    uwrosv2_booster_put_i32_le(out + 20u, r->led_pattern_code);
    return 24u;
}
static inline int uwrosv2_booster_booster_head_hand_aux_cmd_decode(const uint8_t *data, size_t len, uwrosv2_booster_booster_head_hand_aux_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_booster_get_i32_le(data) != INT32_C(1464992771)) return 0;
    out->hand_side_code = uwrosv2_booster_get_i32_le(data + 4u);
    out->head_pitch_mrad = uwrosv2_booster_get_i32_le(data + 8u);
    out->head_yaw_mrad = uwrosv2_booster_get_i32_le(data + 12u);
    out->hand_close_permille = uwrosv2_booster_get_i32_le(data + 16u);
    out->led_pattern_code = uwrosv2_booster_get_i32_le(data + 20u);
    return uwrosv2_booster_booster_head_hand_aux_cmd_validate(out);
}

/* BoosterDiagTelemetry: Booster IMU quaternion, odometry, and motor health state */
typedef struct {
    int32_t loco_mode_code; /* enum [0..5] */
    int32_t imu_pitch_mrad; /* mrad [-1570..1570] */
    int32_t body_vx_mm_s; /* mm/s [-2000..2500] */
    int32_t batt_soc_pct; /* pct [0..100] */
    int32_t temp_max_mc; /* mdegC [-10000..95000] */
} uwrosv2_booster_booster_diag_telemetry_t;
static inline uwrosv2_booster_booster_diag_telemetry_t uwrosv2_booster_booster_diag_telemetry_sample(void) {
    uwrosv2_booster_booster_diag_telemetry_t r = { INT32_C(2), INT32_C(12), INT32_C(800), INT32_C(89), INT32_C(41200) };
    return r;
}
static inline int uwrosv2_booster_booster_diag_telemetry_validate(const uwrosv2_booster_booster_diag_telemetry_t *r) {
    if (!r) return 0;
    if (r->loco_mode_code < INT32_C(0) || r->loco_mode_code > INT32_C(5)) return 0;
    if (r->imu_pitch_mrad < INT32_C(-1570) || r->imu_pitch_mrad > INT32_C(1570)) return 0;
    if (r->body_vx_mm_s < INT32_C(-2000) || r->body_vx_mm_s > INT32_C(2500)) return 0;
    if (r->batt_soc_pct < INT32_C(0) || r->batt_soc_pct > INT32_C(100)) return 0;
    if (r->temp_max_mc < INT32_C(-10000) || r->temp_max_mc > INT32_C(95000)) return 0;
    return 1;
}
static inline size_t uwrosv2_booster_booster_diag_telemetry_encode(const uwrosv2_booster_booster_diag_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_booster_booster_diag_telemetry_validate(r)) return 0u;
    uwrosv2_booster_put_i32_le(out, INT32_C(1464992772));
    uwrosv2_booster_put_i32_le(out + 4u, r->loco_mode_code);
    uwrosv2_booster_put_i32_le(out + 8u, r->imu_pitch_mrad);
    uwrosv2_booster_put_i32_le(out + 12u, r->body_vx_mm_s);
    uwrosv2_booster_put_i32_le(out + 16u, r->batt_soc_pct);
    uwrosv2_booster_put_i32_le(out + 20u, r->temp_max_mc);
    return 24u;
}
static inline int uwrosv2_booster_booster_diag_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_booster_booster_diag_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_booster_get_i32_le(data) != INT32_C(1464992772)) return 0;
    out->loco_mode_code = uwrosv2_booster_get_i32_le(data + 4u);
    out->imu_pitch_mrad = uwrosv2_booster_get_i32_le(data + 8u);
    out->body_vx_mm_s = uwrosv2_booster_get_i32_le(data + 12u);
    out->batt_soc_pct = uwrosv2_booster_get_i32_le(data + 16u);
    out->temp_max_mc = uwrosv2_booster_get_i32_le(data + 20u);
    return uwrosv2_booster_booster_diag_telemetry_validate(out);
}

/* BoosterLocoModeClient: Transition Booster humanoid between Damping, Prepare, and Walking (booster::robot::b1::B1LocoClient::ChangeMode) */
typedef struct {
    uwrosv2_booster_client_t *client;
    uint64_t next_seq;
} uwrosv2_booster_booster_loco_mode_client_t;
static inline uwrosv2_booster_booster_loco_mode_client_t uwrosv2_booster_booster_loco_mode_client_init(uwrosv2_booster_client_t *client) {
    uwrosv2_booster_booster_loco_mode_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_booster_booster_loco_mode_client_change_locomotion_mode(uwrosv2_booster_booster_loco_mode_client_t *s, const uwrosv2_booster_booster_loco_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_booster_booster_loco_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_booster_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* BoosterLowMotorClient: Write 500Hz joint PD + feedforward torque commands (booster_interface::msg::LowCmd) */
typedef struct {
    uwrosv2_booster_client_t *client;
    uint64_t next_seq;
} uwrosv2_booster_booster_low_motor_client_t;
static inline uwrosv2_booster_booster_low_motor_client_t uwrosv2_booster_booster_low_motor_client_init(uwrosv2_booster_client_t *client) {
    uwrosv2_booster_booster_low_motor_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_booster_booster_low_motor_client_publish_low_level_motor_cmd(uwrosv2_booster_booster_low_motor_client_t *s, const uwrosv2_booster_booster_low_motor_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_booster_booster_low_motor_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_booster_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* BoosterHeadHandAuxClient: Steer head pan-tilt, grasp hands, and update status LEDs (booster::robot::b1::B1LocoClient::RotateHead / ControlDexterousHand) */
typedef struct {
    uwrosv2_booster_client_t *client;
    uint64_t next_seq;
} uwrosv2_booster_booster_head_hand_aux_client_t;
static inline uwrosv2_booster_booster_head_hand_aux_client_t uwrosv2_booster_booster_head_hand_aux_client_init(uwrosv2_booster_client_t *client) {
    uwrosv2_booster_booster_head_hand_aux_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_booster_booster_head_hand_aux_client_rotate_head_and_control_hand(uwrosv2_booster_booster_head_hand_aux_client_t *s, const uwrosv2_booster_booster_head_hand_aux_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_booster_booster_head_hand_aux_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_booster_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* BoosterDiagTelemetryClient: Monitor IMU state, body velocity, and thermal limits (booster_interface::msg::ImuState / LowState) */
typedef struct {
    uwrosv2_booster_client_t *client;
    uint64_t next_seq;
} uwrosv2_booster_booster_diag_telemetry_client_t;
static inline uwrosv2_booster_booster_diag_telemetry_client_t uwrosv2_booster_booster_diag_telemetry_client_init(uwrosv2_booster_client_t *client) {
    uwrosv2_booster_booster_diag_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_booster_booster_diag_telemetry_client_decode_imu_and_motor_diag(uwrosv2_booster_booster_diag_telemetry_client_t *s, const uwrosv2_booster_booster_diag_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_booster_booster_diag_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_booster_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_BOOSTER_NATIVE_GROUP_COUNT 2u
#define UWROSV2_BOOSTER_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_BOOSTER_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_BOOSTER_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_BOOSTER_MUJOCO_MODEL "scene.xml"
#define UWROSV2_BOOSTER_MUJOCO_JOINT "AAHead_yaw"
#define UWROSV2_BOOSTER_MUJOCO_ACTUATOR "AAHead_yaw"
#define UWROSV2_BOOSTER_MUJOCO_ACTUATION "actuator"
#define UWROSV2_BOOSTER_MUJOCO_NQ 30u
#define UWROSV2_BOOSTER_MUJOCO_NV 29u
#define UWROSV2_BOOSTER_MUJOCO_NU 23u
#define UWROSV2_BOOSTER_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_BOOSTER_MUJOCO_DIRECT_POS_URAD INT64_C(255504)

static inline int uwrosv2_booster_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 46u) return 0;
    static const uint16_t slots[] = {
        7, 4, 14, 15, 0, 0, 0, 0, 0, 0, 12, 5, 6, 8, 0, 16,
        9, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 10, 11, 13, 1, 2,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "B1LocoClient::Init", 18u },
        { "B1LocoClient::ChangeMode", 24u },
        { "B1LocoClient::Move", 18u },
        { "B1LocoClient::RotateHead", 24u },
        { "B1LocoClient::GetMode", 21u },
        { "B1LocoClient::ControlDexterousHand", 34u },
        { "B1LocoClient::WaveHand", 22u },
        { "B1LocoClient::Handshake", 23u },
        { "B1LocoClient::SwitchHandEndEffectorControlMode", 46u },
        { "B1LocoClient::SendApiRequest", 28u },
        { "B1LowClient::Init", 17u },
        { "B1LowClient::PublishLowCmd", 26u },
        { "B1LowClient::SubscribeLowState", 30u },
        { "B1LowClient::SubscribeImu", 25u },
        { "B1LowClient::SubscribeOdometer", 30u },
        { "B1AudioClient::SubscribeSubtitle", 32u },
    };
    uint32_t h = UINT32_C(2166136261);
    for (size_t i = 0; i < n; ++i) h = (h ^ (uint8_t)name[i]) * UINT32_C(16777619);
    for (unsigned i = 0; i < 7u; ++i) {
        const uint16_t slot = slots[(h + i) & 31u];
        if (!slot) return 0;
        if (keys[slot - 1u].length == n && memcmp(name, keys[slot - 1u].text, n) == 0) return 1;
    }
    return 0;
}
static inline int uwrosv2_booster_has_native_method(const char *name) {
    return name && uwrosv2_booster_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_booster_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",booster_interface,booster_robotics_sdk,"
    };
    return uwrosv2_booster_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_booster_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_booster_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_booster_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_booster_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_booster_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_booster_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_booster_put_u64_le(out, seq);
    uwrosv2_booster_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_booster_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_booster_put_u64_le(out + 256u, abits);
    uwrosv2_booster_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_booster_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_booster_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_booster_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_booster_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
