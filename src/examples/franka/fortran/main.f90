program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(84) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -14_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -16_c_int8_t, -65_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -24_c_int8_t, -65_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -16_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -48_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -16_c_int8_t, -65_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -96_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -80_c_int8_t, -65_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -64_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -48_c_int8_t, -65_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(84) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, -14_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -65_c_int8_t, -16_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -65_c_int8_t, -24_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, -16_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, -48_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -65_c_int8_t, -16_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, -96_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -65_c_int8_t, -80_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, -64_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -65_c_int8_t, -48_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  real(c_double) :: v_position
  real(c_double) :: v_desired_position
  real(c_double) :: v_commanded_position
  real(c_double) :: v_commanded_velocity
  real(c_double) :: v_commanded_acceleration
  if (wros_plat_read_position(sample, 84_c_size_t, 1_c_size_t, v_position) /= 1 .or. v_position /= -1.0_c_double) stop 1
  if (wros_plat_read_position(sample, 83_c_size_t, 1_c_size_t, v_position) /= 0) stop 2
  if (wros_plat_read_position(big_sample, 84_c_size_t, 1_c_size_t, v_position) /= 1 .or. v_position /= -1.0_c_double) stop 3
  if (wros_plat_read_desired_position(sample, 84_c_size_t, 1_c_size_t, v_desired_position) /= 1 .or. v_desired_position /= 1.0_c_double) stop 1
  if (wros_plat_read_desired_position(sample, 83_c_size_t, 1_c_size_t, v_desired_position) /= 0) stop 2
  if (wros_plat_read_desired_position(big_sample, 84_c_size_t, 1_c_size_t, v_desired_position) /= 1 .or. v_desired_position /= 1.0_c_double) stop 3
  if (wros_plat_read_commanded_position(sample, 84_c_size_t, 1_c_size_t, v_commanded_position) /= 1 .or. v_commanded_position /= -1.0_c_double) stop 1
  if (wros_plat_read_commanded_position(sample, 83_c_size_t, 1_c_size_t, v_commanded_position) /= 0) stop 2
  if (wros_plat_read_commanded_position(big_sample, 84_c_size_t, 1_c_size_t, v_commanded_position) /= 1 .or. v_commanded_position /= -1.0_c_double) stop 3
  if (wros_plat_read_commanded_velocity(sample, 84_c_size_t, 1_c_size_t, v_commanded_velocity) /= 1 .or. v_commanded_velocity /= -0.0625_c_double) stop 1
  if (wros_plat_read_commanded_velocity(sample, 83_c_size_t, 1_c_size_t, v_commanded_velocity) /= 0) stop 2
  if (wros_plat_read_commanded_velocity(big_sample, 84_c_size_t, 1_c_size_t, v_commanded_velocity) /= 1 .or. v_commanded_velocity /= -0.0625_c_double) stop 3
  if (wros_plat_read_commanded_acceleration(sample, 84_c_size_t, 1_c_size_t, v_commanded_acceleration) /= 1 .or. v_commanded_acceleration /= -0.25_c_double) stop 1
  if (wros_plat_read_commanded_acceleration(sample, 83_c_size_t, 1_c_size_t, v_commanded_acceleration) /= 0) stop 2
  if (wros_plat_read_commanded_acceleration(big_sample, 84_c_size_t, 1_c_size_t, v_commanded_acceleration) /= 1 .or. v_commanded_acceleration /= -0.25_c_double) stop 3
end program main
