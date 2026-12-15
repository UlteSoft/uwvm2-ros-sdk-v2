# Load wrosstate.so built from bridge.c and projection.c with dyn.load.
read_state <- local({
  fields <- c("kind", "count", "position", "velocity", "effort", "name_length", "name_byte", "frame_length", "frame_byte", "sec", "nanosec", "stamp_low", "stamp_high", "time", "error", "battery_charge", "base_translation", "base_orientation", "base_linear_velocity", "base_angular_velocity", "imu_orientation", "imu_angular_velocity", "imu_linear_acceleration", "imu_magnetic_field", "motor_position", "motor_velocity", "motor_torque", "joint_position", "joint_velocity")
  function(body, profile, field, index = 0, octet = 0) {
    if (!is.character(field) || length(field) != 1L) stop("invalid field")
    key <- match(field, fields)
    if (is.na(key)) stop("unknown field")
    .Call("read_state", body, profile, key - 1L, index, octet, PACKAGE = "wrosstate")
  }
})
