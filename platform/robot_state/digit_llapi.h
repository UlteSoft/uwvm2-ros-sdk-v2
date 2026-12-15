/* Site-side observation adapter for Agility's 20-motor LLAPI header. Never
   initializes the robot, accesses its transport, or sends any command. */
#pragma once
#include <lowlevelapi.h>
#include "observations.h"

#if NUM_MOTORS != 20
#error "select the 20-motor Digit LLAPI profile"
#endif

static inline void wros_digit_store(uint8_t *out, uint64_t value, unsigned n) {
    for (unsigned i = 0; i < n; ++i) out[i] = (uint8_t)(value >> (8 * i));
}

/* Returns the packet size including a four-byte LE length, or zero on failure.
   Supply only a new observation accepted by the site's LLAPI owner. */
static inline size_t wros_digit_observation(const llapi_observation_t *obs, uint8_t *out, size_t capacity) {
    static const struct { const char *name; unsigned motor; } motors[] = {
        {"left_elbow", LeftElbow}, {"left_hip_pitch", LeftHipPitch},
        {"left_hip_roll", LeftHipRoll}, {"left_hip_yaw", LeftHipYaw},
        {"left_knee", LeftKnee}, {"left_shoulder_pitch", LeftShoulderPitch},
        {"left_shoulder_roll", LeftShoulderRoll}, {"left_shoulder_yaw", LeftShoulderYaw},
        {"left_toe_A", LeftToeA}, {"left_toe_B", LeftToeB},
        {"right_elbow", RightElbow}, {"right_hip_pitch", RightHipPitch},
        {"right_hip_roll", RightHipRoll}, {"right_hip_yaw", RightHipYaw},
        {"right_knee", RightKnee}, {"right_shoulder_pitch", RightShoulderPitch},
        {"right_shoulder_roll", RightShoulderRoll}, {"right_shoulder_yaw", RightShoulderYaw},
        {"right_toe_A", RightToeA}, {"right_toe_B", RightToeB}
    };
    if (!out || !obs || capacity < 24 || obs->error || sizeof(double) != 8) return 0;
    double ns = obs->time * 1e9;
    if (!(ns >= 0 && ns < 18446744073709551616.0)) return 0;
    wros_digit_store(out + 4, UINT32_C(0x31535257), 4);
    wros_digit_store(out + 8, WROS_STATE_AGILITY_DIGIT_LLAPI, 4);
    wros_digit_store(out + 12, (uint64_t)(ns + 0.5), 8);
    wros_digit_store(out + 20, NUM_MOTORS, 2);
    wros_digit_store(out + 22, WROS_STATE_VELOCITY | WROS_STATE_EFFORT, 2);
    size_t at = 24;
    uint32_t seen = 0;
    for (unsigned i = 0; i < sizeof(motors) / sizeof(motors[0]); ++i) {
        unsigned m = motors[i].motor;
        if (m >= NUM_MOTORS || (seen & (1u << m))) return 0;
        seen |= 1u << m;
        size_t n = 0;
        while (motors[i].name[n]) ++n;
        if (capacity - at < n + 25) return 0;
        out[at++] = (uint8_t)n;
        for (size_t k = 0; k < n; ++k) out[at++] = (uint8_t)motors[i].name[k];
        const double values[] = {obs->motor.position[m], obs->motor.velocity[m], obs->motor.torque[m]};
        for (unsigned j = 0; j < 3; ++j) {
            uint64_t bits;
            for (unsigned k = 0; k < 8; ++k)
                ((unsigned char *)&bits)[k] = ((const unsigned char *)&values[j])[k];
            if (((bits >> 52) & 2047) == 2047) return 0;
            wros_digit_store(out + at, bits, 8);
            at += 8;
        }
    }
    wros_digit_store(out, at - 4, 4);
    return at;
}

/* Older motor-only headers can still use the WRS1 entry point above.
   The full representation uses the exact indexed layout in models.json. */
#if defined(NUM_JOINTS) && NUM_JOINTS == 10
#define WROS_DIGIT_HAS_FULL_OBSERVATION 1
typedef char wros_digit_llapi_order_check[
    LeftHipRoll == 0 && LeftHipYaw == 1 && LeftHipPitch == 2 && LeftKnee == 3 &&
    LeftToeA == 4 && LeftToeB == 5 && RightHipRoll == 6 && RightHipYaw == 7 &&
    RightHipPitch == 8 && RightKnee == 9 && RightToeA == 10 && RightToeB == 11 &&
    LeftShoulderRoll == 12 && LeftShoulderPitch == 13 && LeftShoulderYaw == 14 && LeftElbow == 15 &&
    RightShoulderRoll == 16 && RightShoulderPitch == 17 && RightShoulderYaw == 18 && RightElbow == 19 &&
    LeftShin == 0 && LeftTarsus == 1 && LeftToePitch == 2 && LeftToeRoll == 3 && LeftHeelSpring == 4 &&
    RightShin == 5 && RightTarsus == 6 && RightToePitch == 7 && RightToeRoll == 8 && RightHeelSpring == 9
    ? 1 : -1];

/* A length-prefixed snapshot including error status for diagnostics. */
static inline size_t wros_digit_observation_full(const llapi_observation_t *obs, uint8_t *out, size_t capacity) {
    if (!obs || !out || sizeof(double) != 8 || capacity < WROS_DIGIT_BYTES + 4 ||
        obs->battery_charge < 0 || obs->battery_charge > 100) return 0;
    wros_digit_store(out + 4, UINT32_C(0x314f4457), 4);
    wros_digit_store(out + 8, WROS_STATE_AGILITY_DIGIT_OBSERVATION, 4);
    wros_digit_store(out + 12, obs->error ? 1 : 0, 2);
    wros_digit_store(out + 14, (uint16_t)obs->battery_charge, 2);
    wros_digit_store(out + 16, 0, 4);
    const double base[] = {obs->base.orientation.w, obs->base.orientation.x,
                           obs->base.orientation.y, obs->base.orientation.z};
    const double imu[] = {obs->imu.orientation.w, obs->imu.orientation.x,
                          obs->imu.orientation.y, obs->imu.orientation.z};
    const double *groups[] = {&obs->time, obs->base.translation, base, obs->base.linear_velocity,
        obs->base.angular_velocity, imu, obs->imu.angular_velocity, obs->imu.linear_acceleration,
        obs->imu.magnetic_field, obs->motor.position, obs->motor.velocity, obs->motor.torque,
        obs->joint.position, obs->joint.velocity};
    const unsigned widths[] = {1, 3, 4, 3, 3, 4, 3, 3, 3, 20, 20, 20, 10, 10};
    size_t at = 20;
    for (unsigned i = 0; i < sizeof(widths) / sizeof(widths[0]); ++i) {
        for (unsigned j = 0; j < widths[i]; ++j, at += 8) {
            uint64_t bits;
            for (unsigned k = 0; k < 8; ++k)
                ((unsigned char *)&bits)[k] = ((const unsigned char *)&groups[i][j])[k];
            if (((bits >> 52) & 2047) == 2047 || (i == 0 && (bits >> 63))) return 0;
            wros_digit_store(out + at, bits, 8);
        }
    }
    wros_digit_store(out, at - 4, 4);
    return at;
}

/* Reconstruct only the observation struct. No LLAPI entry points are called. */
static inline int wros_digit_to_llapi(const uint8_t *frame, size_t size, llapi_observation_t *obs) {
    wros_digit_state d;
    if (!obs || !wros_digit_open(&d, frame, size)) return 0;
    obs->time = d.time;
    obs->error = d.error != 0;
    obs->battery_charge = (int16_t)d.battery_charge;
#define WROS_DIGIT_COPY(group, field) do { \
    for (size_t i = 0; i < sizeof(d.group##_##field) / sizeof(double); ++i) \
        obs->group.field[i] = d.group##_##field[i]; \
} while (0)
    WROS_DIGIT_COPY(base, translation);
    WROS_DIGIT_COPY(base, linear_velocity);
    WROS_DIGIT_COPY(base, angular_velocity);
    WROS_DIGIT_COPY(imu, angular_velocity);
    WROS_DIGIT_COPY(imu, linear_acceleration);
    WROS_DIGIT_COPY(imu, magnetic_field);
    WROS_DIGIT_COPY(motor, position);
    WROS_DIGIT_COPY(motor, velocity);
    WROS_DIGIT_COPY(motor, torque);
    WROS_DIGIT_COPY(joint, position);
    WROS_DIGIT_COPY(joint, velocity);
#undef WROS_DIGIT_COPY
    obs->base.orientation.w = d.base_orientation[0];
    obs->base.orientation.x = d.base_orientation[1];
    obs->base.orientation.y = d.base_orientation[2];
    obs->base.orientation.z = d.base_orientation[3];
    obs->imu.orientation.w = d.imu_orientation[0];
    obs->imu.orientation.x = d.imu_orientation[1];
    obs->imu.orientation.y = d.imu_orientation[2];
    obs->imu.orientation.z = d.imu_orientation[3];
    return 1;
}
#endif /* 10-joint LLAPI */
