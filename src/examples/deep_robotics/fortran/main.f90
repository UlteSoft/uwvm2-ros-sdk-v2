program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(40) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -128_c_int8_t, 62_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 64_c_int8_t, -65_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -64_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 24_c_int8_t, 65_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(40) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 62_c_int8_t, -128_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -65_c_int8_t, 64_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    63_c_int8_t, -64_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 65_c_int8_t, 24_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  real(c_float) :: v_roll
  real(c_float) :: v_yaw
  real(c_float) :: v_omega_z
  real(c_float) :: v_acc_z
  if (wros_plat_read_roll(sample, 40_c_size_t, v_roll) /= 1 .or. v_roll /= 0.25_c_float) stop 1
  if (wros_plat_read_roll(sample, 39_c_size_t, v_roll) /= 0) stop 2
  if (wros_plat_read_roll(big_sample, 40_c_size_t, v_roll) /= 1 .or. v_roll /= 0.25_c_float) stop 3
  if (wros_plat_read_yaw(sample, 40_c_size_t, v_yaw) /= 1 .or. v_yaw /= -0.75_c_float) stop 1
  if (wros_plat_read_yaw(sample, 39_c_size_t, v_yaw) /= 0) stop 2
  if (wros_plat_read_yaw(big_sample, 40_c_size_t, v_yaw) /= 1 .or. v_yaw /= -0.75_c_float) stop 3
  if (wros_plat_read_omega_z(sample, 40_c_size_t, v_omega_z) /= 1 .or. v_omega_z /= 1.5_c_float) stop 1
  if (wros_plat_read_omega_z(sample, 39_c_size_t, v_omega_z) /= 0) stop 2
  if (wros_plat_read_omega_z(big_sample, 40_c_size_t, v_omega_z) /= 1 .or. v_omega_z /= 1.5_c_float) stop 3
  if (wros_plat_read_acc_z(sample, 40_c_size_t, v_acc_z) /= 1 .or. v_acc_z /= 9.5_c_float) stop 1
  if (wros_plat_read_acc_z(sample, 39_c_size_t, v_acc_z) /= 0) stop 2
  if (wros_plat_read_acc_z(big_sample, 40_c_size_t, v_acc_z) /= 1 .or. v_acc_z /= 9.5_c_float) stop 3
end program main
