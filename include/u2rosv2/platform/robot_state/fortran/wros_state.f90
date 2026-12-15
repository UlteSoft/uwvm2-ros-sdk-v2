module wros_state
  use iso_c_binding
  implicit none
  integer(c_int32_t), parameter :: field_kind = 0
  integer(c_int32_t), parameter :: field_count = 1
  integer(c_int32_t), parameter :: field_position = 2
  integer(c_int32_t), parameter :: field_velocity = 3
  integer(c_int32_t), parameter :: field_effort = 4
  integer(c_int32_t), parameter :: field_name_length = 5
  integer(c_int32_t), parameter :: field_name_byte = 6
  integer(c_int32_t), parameter :: field_frame_length = 7
  integer(c_int32_t), parameter :: field_frame_byte = 8
  integer(c_int32_t), parameter :: field_sec = 9
  integer(c_int32_t), parameter :: field_nanosec = 10
  integer(c_int32_t), parameter :: field_stamp_low = 11
  integer(c_int32_t), parameter :: field_stamp_high = 12
  integer(c_int32_t), parameter :: field_time = 13
  integer(c_int32_t), parameter :: field_error = 14
  integer(c_int32_t), parameter :: field_battery_charge = 15
  integer(c_int32_t), parameter :: field_base_translation = 16
  integer(c_int32_t), parameter :: field_base_orientation = 17
  integer(c_int32_t), parameter :: field_base_linear_velocity = 18
  integer(c_int32_t), parameter :: field_base_angular_velocity = 19
  integer(c_int32_t), parameter :: field_imu_orientation = 20
  integer(c_int32_t), parameter :: field_imu_angular_velocity = 21
  integer(c_int32_t), parameter :: field_imu_linear_acceleration = 22
  integer(c_int32_t), parameter :: field_imu_magnetic_field = 23
  integer(c_int32_t), parameter :: field_motor_position = 24
  integer(c_int32_t), parameter :: field_motor_velocity = 25
  integer(c_int32_t), parameter :: field_motor_torque = 26
  integer(c_int32_t), parameter :: field_joint_position = 27
  integer(c_int32_t), parameter :: field_joint_velocity = 28
  interface
    function project(data,n,profile,field,idx,octet) bind(c,name="wros_state_read")
      import c_int8_t,c_int32_t,c_double
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_int32_t), value :: n,profile,field,idx,octet
      real(c_double) :: project
    end function
  end interface
  private :: project
contains
  function read_state(data,profile,field,idx,octet) result(value)
    use ieee_arithmetic
    integer(c_int8_t), intent(in) :: data(:)
    integer(c_int64_t), intent(in) :: profile
    integer(c_int32_t), intent(in) :: field
    integer(c_int32_t), optional, intent(in) :: idx,octet
    integer(c_int32_t) :: i,j,p
    real(c_double) :: value
    value = ieee_value(0.0_c_double,ieee_quiet_nan)
    if (size(data,kind=c_int64_t)>15380 .or. profile<1 .or. profile>4294967295_c_int64_t) return
    i=0
    j=0
    if (present(idx)) i=idx
    if (present(octet)) j=octet
    p=int(profile-merge(4294967296_c_int64_t,0_c_int64_t,profile>2147483647),c_int32_t)
    value=project(data,size(data,kind=c_int32_t),p,field,i,j)
  end function
end module
