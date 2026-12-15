/* Scalar access for FFI callers. The input is a complete observation body,
   never a status-prefixed transfer. No global session or retained pointer. */
#pragma once
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
enum wros_state_field {
    WROS_KIND = 0, WROS_COUNT, WROS_POSITION, WROS_VELOCITY, WROS_EFFORT,
    WROS_NAME_LENGTH, WROS_NAME_BYTE, WROS_FRAME_LENGTH, WROS_FRAME_BYTE,
    WROS_SEC, WROS_NANOSEC, WROS_STAMP_LOW, WROS_STAMP_HIGH,
    WROS_TIME, WROS_ERROR, WROS_BATTERY_CHARGE,
    WROS_BASE_TRANSLATION, WROS_BASE_ORIENTATION, WROS_BASE_LINEAR_VELOCITY, WROS_BASE_ANGULAR_VELOCITY,
    WROS_IMU_ORIENTATION, WROS_IMU_ANGULAR_VELOCITY, WROS_IMU_LINEAR_ACCELERATION, WROS_IMU_MAGNETIC_FIELD,
    WROS_MOTOR_POSITION, WROS_MOTOR_VELOCITY, WROS_MOTOR_TORQUE, WROS_JOINT_POSITION, WROS_JOINT_VELOCITY
};
/* index selects a joint/vector component (zero based); byte selects a UTF-8
   octet for NAME_BYTE and FRAME_BYTE. Unused indices must be zero. KIND:
   1 WRS1, 2 WRJ1, 3 WDO1. NaN indicates missing, invalid or out of range.
   Keep data[0..size) readable and immutable for the entire call. */
double wros_state_read(const uint8_t *data, uint32_t size, uint32_t profile,
                       uint32_t field, uint32_t index, uint32_t byte);
#ifdef __cplusplus
}
#endif
