module wros_state;
private extern(C) double wros_state_read(const(ubyte)*, uint, uint, uint, uint, uint) nothrow @nogc;
enum Field : uint {
    kind = 0,
    count = 1,
    position = 2,
    velocity = 3,
    effort = 4,
    name_length = 5,
    name_byte = 6,
    frame_length = 7,
    frame_byte = 8,
    sec = 9,
    nanosec = 10,
    stamp_low = 11,
    stamp_high = 12,
    time = 13,
    error = 14,
    battery_charge = 15,
    base_translation = 16,
    base_orientation = 17,
    base_linear_velocity = 18,
    base_angular_velocity = 19,
    imu_orientation = 20,
    imu_angular_velocity = 21,
    imu_linear_acceleration = 22,
    imu_magnetic_field = 23,
    motor_position = 24,
    motor_velocity = 25,
    motor_torque = 26,
    joint_position = 27,
    joint_velocity = 28,
}
double readState(scope const(ubyte)[] data, uint profile, Field field, uint index=0, uint octet=0)
    nothrow @nogc {
    if (data.length > 15380) return double.nan;
    return wros_state_read(data.ptr, cast(uint)data.length, profile, field, index, octet);
}
