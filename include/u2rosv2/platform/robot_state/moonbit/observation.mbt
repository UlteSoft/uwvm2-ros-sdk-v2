pub let field_kind : UInt = 0U
pub let field_count : UInt = 1U
pub let field_position : UInt = 2U
pub let field_velocity : UInt = 3U
pub let field_effort : UInt = 4U
pub let field_name_length : UInt = 5U
pub let field_name_byte : UInt = 6U
pub let field_frame_length : UInt = 7U
pub let field_frame_byte : UInt = 8U
pub let field_sec : UInt = 9U
pub let field_nanosec : UInt = 10U
pub let field_stamp_low : UInt = 11U
pub let field_stamp_high : UInt = 12U
pub let field_time : UInt = 13U
pub let field_error : UInt = 14U
pub let field_battery_charge : UInt = 15U
pub let field_base_translation : UInt = 16U
pub let field_base_orientation : UInt = 17U
pub let field_base_linear_velocity : UInt = 18U
pub let field_base_angular_velocity : UInt = 19U
pub let field_imu_orientation : UInt = 20U
pub let field_imu_angular_velocity : UInt = 21U
pub let field_imu_linear_acceleration : UInt = 22U
pub let field_imu_magnetic_field : UInt = 23U
pub let field_motor_position : UInt = 24U
pub let field_motor_velocity : UInt = 25U
pub let field_motor_torque : UInt = 26U
pub let field_joint_position : UInt = 27U
pub let field_joint_velocity : UInt = 28U

#borrow(data)
extern "C" fn project(data : Bytes, size : UInt, profile : UInt, field : UInt, index : UInt, octet : UInt) -> Double = "wros_state_read"

pub fn read_state(data : Bytes, profile : UInt, field : UInt, index : UInt, octet : UInt) -> Double? {
  if data.length() > 15380 { return None }
  let value = project(data, data.length().reinterpret_as_uint(), profile, field, index, octet)
  if value.is_nan() { None } else { Some(value) }
}
