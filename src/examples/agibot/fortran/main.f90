program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(46) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 6_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    102_c_int8_t, 114_c_int8_t, 97_c_int8_t, 109_c_int8_t, 101_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -32_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -48_c_int8_t, -65_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -4_c_int8_t, 63_c_int8_t, 1_c_int8_t, 1_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(46) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 6_c_int8_t,  &
    102_c_int8_t, 114_c_int8_t, 97_c_int8_t, 109_c_int8_t, 101_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, -32_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -65_c_int8_t, -48_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, -4_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 1_c_int8_t, 1_c_int8_t &
  ]
  real(c_double) :: v_position
  real(c_double) :: v_velocity
  real(c_double) :: v_effort
  integer(c_int16_t) :: v_error_code
  if (wros_plat_read_position(sample, 46_c_size_t, v_position) /= 1 .or. v_position /= 0.5_c_double) stop 1
  if (wros_plat_read_position(sample, 45_c_size_t, v_position) /= 0) stop 2
  if (wros_plat_read_position(big_sample, 46_c_size_t, v_position) /= 1 .or. v_position /= 0.5_c_double) stop 3
  if (wros_plat_read_velocity(sample, 46_c_size_t, v_velocity) /= 1 .or. v_velocity /= -0.25_c_double) stop 1
  if (wros_plat_read_velocity(sample, 45_c_size_t, v_velocity) /= 0) stop 2
  if (wros_plat_read_velocity(big_sample, 46_c_size_t, v_velocity) /= 1 .or. v_velocity /= -0.25_c_double) stop 3
  if (wros_plat_read_effort(sample, 46_c_size_t, v_effort) /= 1 .or. v_effort /= 1.75_c_double) stop 1
  if (wros_plat_read_effort(sample, 45_c_size_t, v_effort) /= 0) stop 2
  if (wros_plat_read_effort(big_sample, 46_c_size_t, v_effort) /= 1 .or. v_effort /= 1.75_c_double) stop 3
  if (wros_plat_read_error_code(sample, 46_c_size_t, v_error_code) /= 1 .or. v_error_code /= 257_c_int16_t) stop 1
  if (wros_plat_read_error_code(sample, 45_c_size_t, v_error_code) /= 0) stop 2
  if (wros_plat_read_error_code(big_sample, 46_c_size_t, v_error_code) /= 1 .or. v_error_code /= 257_c_int16_t) stop 3
end program main
