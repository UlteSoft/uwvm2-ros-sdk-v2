/* Bounded observation decoders for native applications and freestanding Wasm. */
#pragma once
#include "robot_state.h"

typedef struct {
    const uint8_t *data;
    unsigned size;
} wros_state_text;

typedef struct {
    int32_t sec;
    uint32_t nanosec;
    wros_state_text frame_id, name[128];
    unsigned count, flags; /* 1 position, 2 velocity, 4 effort */
    const uint8_t *position, *velocity, *effort; /* nullable LE binary64 arrays */
} wros_ros_joint_state;

static inline int wros_state_utf8(const uint8_t *s, unsigned n) {
    for (unsigned i = 0; i < n;) {
        unsigned c = s[i++];
        if (!c) return 0;
        if (c < 128) continue;
        unsigned rest = c < 0xe0 ? 1 : c < 0xf0 ? 2 : 3;
        if (c < 0xc2 || c > 0xf4 || rest > n - i ||
            (c == 0xe0 && s[i] < 0xa0) || (c == 0xed && s[i] >= 0xa0) ||
            (c == 0xf0 && s[i] < 0x90) || (c == 0xf4 && s[i] >= 0x90)) return 0;
        while (rest--) if ((s[i++] & 0xc0) != 0x80) return 0;
    }
    return 1;
}

/* Views borrow the input. Discard the output on failure. */
static inline int wros_ros_open(wros_ros_joint_state *out, uint32_t profile,
                                const uint8_t *p, size_t size) {
    if (!out || !p || !profile || size < 24 || size > WROS_STATE_MAX_BYTES ||
        wros_state_load(p, 4) != UINT32_C(0x314a5257) || wros_state_load(p + 4, 4) != profile ||
        wros_state_load(p + 12, 4) >= 1000000000 || wros_state_load(p + 22, 2)) return 0;
    unsigned count = (unsigned)wros_state_load(p + 16, 2);
    unsigned flags = (unsigned)wros_state_load(p + 18, 2);
    unsigned frame = (unsigned)wros_state_load(p + 20, 2);
    if (count > 128 || flags > 7 || (!count && flags) || frame > 255 || frame > size - 24 ||
        !wros_state_utf8(p + 24, frame)) return 0;
    unsigned at = 24 + frame;
    for (unsigned i = 0; i < count; ++i) {
        if (at == size) return 0;
        unsigned n = p[at++];
        if (!n || n > 95 || n > size - at || !wros_state_utf8(p + at, n)) return 0;
        out->name[i].data = p + at;
        out->name[i].size = n;
        at += n;
    }
    unsigned channels = (flags & 1) + ((flags >> 1) & 1) + (flags >> 2);
    if (size - at != channels * count * 8) return 0;
    for (size_t i = at; i < size; i += 8)
        if ((wros_state_load(p + i + 6, 2) & 0x7ff0) == 0x7ff0) return 0;
    out->sec = (int32_t)wros_state_load(p + 8, 4);
    out->nanosec = (uint32_t)wros_state_load(p + 12, 4);
    out->frame_id.data = p + 24;
    out->frame_id.size = frame;
    out->count = count;
    out->flags = flags;
    out->position = (flags & 1) ? p + at : NULL;
    if (flags & 1) at += 8 * count;
    out->velocity = (flags & 2) ? p + at : NULL;
    if (flags & 2) at += 8 * count;
    out->effort = (flags & 4) ? p + at : NULL;
    return 1;
}

static inline int wros_ros_value(const wros_ros_joint_state *s, unsigned channel,
                                 unsigned index, double *out) {
    if (!s || !out || index >= s->count) return 0;
    const uint8_t *p = channel == 1 ? s->position : channel == 2 ? s->velocity : channel == 4 ? s->effort : NULL;
    if (!p) return 0;
    *out = wros_state_f64(p + 8 * index);
    return 1;
}

#define WROS_DIGIT_BYTES 872u
typedef struct {
    double time;
    unsigned error, battery_charge;
    double base_translation[3], base_orientation[4], base_linear_velocity[3], base_angular_velocity[3];
    double imu_orientation[4], imu_angular_velocity[3], imu_linear_acceleration[3], imu_magnetic_field[3];
    double motor_position[20], motor_velocity[20], motor_torque[20], joint_position[10], joint_velocity[10];
} wros_digit_state;

/* Original LLAPI order. Both orientations are w,x,y,z. */
static inline int wros_digit_open(wros_digit_state *out, const uint8_t *p, size_t size) {
    if (!out || !p || size != WROS_DIGIT_BYTES || wros_state_load(p, 4) != UINT32_C(0x314f4457) ||
        wros_state_load(p + 4, 4) != WROS_STATE_AGILITY_DIGIT_OBSERVATION ||
        wros_state_load(p + 8, 2) > 1 || wros_state_load(p + 10, 2) > 100 ||
        wros_state_load(p + 12, 4) || (p[23] & 128)) return 0;
    for (size_t i = 16; i < size; i += 8)
        if ((wros_state_load(p + i + 6, 2) & 0x7ff0) == 0x7ff0) return 0;
    out->time = wros_state_f64(p + 16);
    out->error = p[8];
    out->battery_charge = p[10];
    size_t at = 24;
#define WROS_GET_GROUP(field) do { \
    for (unsigned j = 0; j < sizeof(out->field) / sizeof(double); ++j, at += 8) \
        out->field[j] = wros_state_f64(p + at); \
} while (0)
    WROS_GET_GROUP(base_translation);
    WROS_GET_GROUP(base_orientation);
    WROS_GET_GROUP(base_linear_velocity);
    WROS_GET_GROUP(base_angular_velocity);
    WROS_GET_GROUP(imu_orientation);
    WROS_GET_GROUP(imu_angular_velocity);
    WROS_GET_GROUP(imu_linear_acceleration);
    WROS_GET_GROUP(imu_magnetic_field);
    WROS_GET_GROUP(motor_position);
    WROS_GET_GROUP(motor_velocity);
    WROS_GET_GROUP(motor_torque);
    WROS_GET_GROUP(joint_position);
    WROS_GET_GROUP(joint_velocity);
#undef WROS_GET_GROUP
    return at == size;
}
