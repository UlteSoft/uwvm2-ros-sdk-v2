#include "projection.h"
#include "observations.h"
#include "projection_profiles.h"

static double invalid(void) {
    const uint8_t quiet_nan[] = {0, 0, 0, 0, 0, 0, 248, 127};
    return wros_state_f64(quiet_nan);
}

static double octet(const uint8_t *p, unsigned n, unsigned byte) {
    return byte < n ? (double)p[byte] : invalid();
}

static double read_ros(const wros_ros_joint_state *s, unsigned f, unsigned i, unsigned byte) {
    if (!i) {
        switch (f) {
        case WROS_KIND: return 2;
        case WROS_COUNT: return s->count;
        case WROS_SEC: return s->sec;
        case WROS_NANOSEC: return s->nanosec;
        case WROS_FRAME_LENGTH: return s->frame_id.size;
        case WROS_FRAME_BYTE: return octet(s->frame_id.data, s->frame_id.size, byte);
        }
    }
    if (i >= s->count) return invalid();
    if (f == WROS_NAME_LENGTH) return s->name[i].size;
    if (f == WROS_NAME_BYTE) return octet(s->name[i].data, s->name[i].size, byte);
    if (f >= WROS_POSITION && f <= WROS_EFFORT) {
        double value;
        if (wros_ros_value(s, 1u << (f - WROS_POSITION), i, &value)) return value;
    }
    return invalid();
}

static double read_joints(wros_state_reader *s, unsigned f, unsigned i, unsigned byte) {
    if (!i) {
        switch (f) {
        case WROS_KIND: return 1;
        case WROS_COUNT: return s->remaining;
        case WROS_STAMP_LOW: return (uint32_t)s->stamp_ns;
        case WROS_STAMP_HIGH: return (uint32_t)(s->stamp_ns >> 32);
        }
    }
    if (i >= s->remaining) return invalid();
    wros_state_joint joint;
    for (unsigned j = 0; j <= i; ++j)
        if (!wros_state_next(s, &joint)) return invalid();
    switch (f) {
    case WROS_NAME_LENGTH: return joint.name_size;
    case WROS_NAME_BYTE: return octet(joint.name, joint.name_size, byte);
    case WROS_POSITION: return joint.position;
    case WROS_VELOCITY: if (s->flags & WROS_STATE_VELOCITY) return joint.velocity; break;
    case WROS_EFFORT: if (s->flags & WROS_STATE_EFFORT) return joint.effort; break;
    }
    return invalid();
}

static double read_digit(const wros_digit_state *s, unsigned f, unsigned i) {
    if (!i) {
        switch (f) {
        case WROS_KIND: return 3;
        case WROS_TIME: return s->time;
        case WROS_ERROR: return s->error;
        case WROS_BATTERY_CHARGE: return s->battery_charge;
        }
    }
#define WROS_GROUP(id, member) case WROS_##id: return i < sizeof(s->member) / sizeof(double) ? s->member[i] : invalid()
    switch (f) {
    WROS_GROUP(BASE_TRANSLATION, base_translation);
    WROS_GROUP(BASE_ORIENTATION, base_orientation);
    WROS_GROUP(BASE_LINEAR_VELOCITY, base_linear_velocity);
    WROS_GROUP(BASE_ANGULAR_VELOCITY, base_angular_velocity);
    WROS_GROUP(IMU_ORIENTATION, imu_orientation);
    WROS_GROUP(IMU_ANGULAR_VELOCITY, imu_angular_velocity);
    WROS_GROUP(IMU_LINEAR_ACCELERATION, imu_linear_acceleration);
    WROS_GROUP(IMU_MAGNETIC_FIELD, imu_magnetic_field);
    WROS_GROUP(MOTOR_POSITION, motor_position);
    WROS_GROUP(MOTOR_VELOCITY, motor_velocity);
    WROS_GROUP(MOTOR_TORQUE, motor_torque);
    WROS_GROUP(JOINT_POSITION, joint_position);
    WROS_GROUP(JOINT_VELOCITY, joint_velocity);
    }
#undef WROS_GROUP
    return invalid();
}

double wros_state_read(const uint8_t *data, uint32_t size, uint32_t profile,
                       uint32_t field, uint32_t index, uint32_t byte) {
    if (!data || size < 8 || size > WROS_STATE_MAX_BYTES || field > WROS_JOINT_VELOCITY ||
        (byte && field != WROS_NAME_BYTE && field != WROS_FRAME_BYTE)) return invalid();
    switch (wros_profile_kind(profile)) {
    case 1: {
        wros_state_reader s;
        if (wros_state_open(&s, profile, data, size)) return read_joints(&s, field, index, byte);
        break;
    }
    case 2: {
        wros_ros_joint_state s;
        if (wros_ros_open(&s, profile, data, size)) return read_ros(&s, field, index, byte);
        break;
    }
    case 3: {
        wros_digit_state s;
        if (wros_digit_open(&s, data, size)) return read_digit(&s, field, index);
        break;
    }
    }
    return invalid();
}
