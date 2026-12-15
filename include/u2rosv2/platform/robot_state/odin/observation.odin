package robot_state

foreign import state "system:wros_state"
foreign state {
    wros_state_read :: proc "c" (data: [^]u8, size, profile, field, index, octet: u32) -> f64 ---
}
Field :: enum u32 {
    Kind = 0,
    Count = 1,
    Position = 2,
    Velocity = 3,
    Effort = 4,
    NameLength = 5,
    NameByte = 6,
    FrameLength = 7,
    FrameByte = 8,
    Sec = 9,
    Nanosec = 10,
    StampLow = 11,
    StampHigh = 12,
    Time = 13,
    Error = 14,
    BatteryCharge = 15,
    BaseTranslation = 16,
    BaseOrientation = 17,
    BaseLinearVelocity = 18,
    BaseAngularVelocity = 19,
    ImuOrientation = 20,
    ImuAngularVelocity = 21,
    ImuLinearAcceleration = 22,
    ImuMagneticField = 23,
    MotorPosition = 24,
    MotorVelocity = 25,
    MotorTorque = 26,
    JointPosition = 27,
    JointVelocity = 28,
}
read_state :: proc(data: []u8, profile: u32, field: Field, index: u32 = 0, octet: u32 = 0) -> f64 {
    if len(data) > 15380 { return transmute(f64)u64(0x7ff8000000000000) }
    return wros_state_read(raw_data(data), u32(len(data)), profile, u32(field), index, octet)
}
