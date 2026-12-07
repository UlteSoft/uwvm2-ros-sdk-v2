program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(40) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -128_c_int8_t, 62_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -64_c_int8_t, -65_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 28_c_int8_t, 65_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(40) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    62_c_int8_t, -128_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -65_c_int8_t, -64_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    65_c_int8_t, 28_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  real(c_float) :: v_rpy
  real(c_float) :: v_gyro
  real(c_float) :: v_acc
  if (wros_plat_read_rpy(sample, 40_c_size_t, 1_c_size_t, v_rpy) /= 1 .or. v_rpy /= 0.25_c_float) stop 1
  if (wros_plat_read_rpy(sample, 39_c_size_t, 1_c_size_t, v_rpy) /= 0) stop 2
  if (wros_plat_read_rpy(big_sample, 40_c_size_t, 1_c_size_t, v_rpy) /= 1 .or. v_rpy /= 0.25_c_float) stop 3
  if (wros_plat_read_gyro(sample, 40_c_size_t, 1_c_size_t, v_gyro) /= 1 .or. v_gyro /= -1.5_c_float) stop 1
  if (wros_plat_read_gyro(sample, 39_c_size_t, 1_c_size_t, v_gyro) /= 0) stop 2
  if (wros_plat_read_gyro(big_sample, 40_c_size_t, 1_c_size_t, v_gyro) /= 1 .or. v_gyro /= -1.5_c_float) stop 3
  if (wros_plat_read_acc(sample, 40_c_size_t, 1_c_size_t, v_acc) /= 1 .or. v_acc /= 9.75_c_float) stop 1
  if (wros_plat_read_acc(sample, 39_c_size_t, 1_c_size_t, v_acc) /= 0) stop 2
  if (wros_plat_read_acc(big_sample, 40_c_size_t, 1_c_size_t, v_acc) /= 1 .or. v_acc /= 9.75_c_float) stop 3
end program main
