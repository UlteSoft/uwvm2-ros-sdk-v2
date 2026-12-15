// Compile with the C module in module.modulemap and link projection.c.
import WrosStateC
public enum StateField: UInt32 {
    case kind = 0
    case count = 1
    case position = 2
    case velocity = 3
    case effort = 4
    case name_length = 5
    case name_byte = 6
    case frame_length = 7
    case frame_byte = 8
    case sec = 9
    case nanosec = 10
    case stamp_low = 11
    case stamp_high = 12
    case time = 13
    case error = 14
    case battery_charge = 15
    case base_translation = 16
    case base_orientation = 17
    case base_linear_velocity = 18
    case base_angular_velocity = 19
    case imu_orientation = 20
    case imu_angular_velocity = 21
    case imu_linear_acceleration = 22
    case imu_magnetic_field = 23
    case motor_position = 24
    case motor_velocity = 25
    case motor_torque = 26
    case joint_position = 27
    case joint_velocity = 28
}
public func readState(_ data: [UInt8], profile: UInt32, field: StateField,
                      index: UInt32 = 0, octet: UInt32 = 0) -> Double {
    guard data.count <= 15380 else { return .nan }
    return data.withUnsafeBufferPointer { bytes in
        wros_state_read(bytes.baseAddress, UInt32(bytes.count), profile, field.rawValue, index, octet)
    }
}
