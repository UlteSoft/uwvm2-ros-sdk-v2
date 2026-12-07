program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(32) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 32_c_int8_t, -64_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 4_c_int8_t, 65_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -66_c_int8_t, 2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(32) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -64_c_int8_t, 32_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 65_c_int8_t, 4_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    -66_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 2_c_int8_t &
  ]
  real(c_float) :: v_force_x
  real(c_float) :: v_force_z
  real(c_float) :: v_moment_z
  integer(c_int32_t) :: v_fs_type
  if (wros_plat_read_force_x(sample, 32_c_size_t, v_force_x) /= 1 .or. v_force_x /= -2.5_c_float) stop 1
  if (wros_plat_read_force_x(sample, 31_c_size_t, v_force_x) /= 0) stop 2
  if (wros_plat_read_force_x(big_sample, 32_c_size_t, v_force_x) /= 1 .or. v_force_x /= -2.5_c_float) stop 3
  if (wros_plat_read_force_z(sample, 32_c_size_t, v_force_z) /= 1 .or. v_force_z /= 8.25_c_float) stop 1
  if (wros_plat_read_force_z(sample, 31_c_size_t, v_force_z) /= 0) stop 2
  if (wros_plat_read_force_z(big_sample, 32_c_size_t, v_force_z) /= 1 .or. v_force_z /= 8.25_c_float) stop 3
  if (wros_plat_read_moment_z(sample, 32_c_size_t, v_moment_z) /= 1 .or. v_moment_z /= -0.125_c_float) stop 1
  if (wros_plat_read_moment_z(sample, 31_c_size_t, v_moment_z) /= 0) stop 2
  if (wros_plat_read_moment_z(big_sample, 32_c_size_t, v_moment_z) /= 1 .or. v_moment_z /= -0.125_c_float) stop 3
  if (wros_plat_read_fs_type(sample, 32_c_size_t, v_fs_type) /= 1 .or. v_fs_type /= 2_c_int32_t) stop 1
  if (wros_plat_read_fs_type(sample, 31_c_size_t, v_fs_type) /= 0) stop 2
  if (wros_plat_read_fs_type(big_sample, 32_c_size_t, v_fs_type) /= 1 .or. v_fs_type /= 2_c_int32_t) stop 3
end program main
