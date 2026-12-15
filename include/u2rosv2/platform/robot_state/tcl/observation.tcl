# Load wrosstate.so built from bridge.c and projection.c.
namespace eval ::robot_state {
    variable fields {kind count position velocity effort name_length name_byte frame_length frame_byte sec nanosec stamp_low stamp_high time error battery_charge base_translation base_orientation base_linear_velocity base_angular_velocity imu_orientation imu_angular_velocity imu_linear_acceleration imu_magnetic_field motor_position motor_velocity motor_torque joint_position joint_velocity}
    proc read_state {body profile field {index 0} {octet 0}} {
        variable fields
        set key [lsearch -exact $fields $field]
        if {$key < 0} {error "unknown observation field"}
        ::wros_state_project $body $profile $key $index $octet
    }
}
