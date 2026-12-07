program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(36) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -32_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -32_c_int8_t, -65_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -32_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -32_c_int8_t, 63_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(36) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, -32_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -65_c_int8_t, -32_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, -32_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, -32_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  real(c_double) :: v_x
  real(c_double) :: v_y
  real(c_double) :: v_z
  real(c_double) :: v_w
  if (wros_plat_read_x(sample, 36_c_size_t, v_x) /= 1 .or. v_x /= 0.5_c_double) stop 1
  if (wros_plat_read_x(sample, 35_c_size_t, v_x) /= 0) stop 2
  if (wros_plat_read_x(big_sample, 36_c_size_t, v_x) /= 1 .or. v_x /= 0.5_c_double) stop 3
  if (wros_plat_read_y(sample, 36_c_size_t, v_y) /= 1 .or. v_y /= -0.5_c_double) stop 1
  if (wros_plat_read_y(sample, 35_c_size_t, v_y) /= 0) stop 2
  if (wros_plat_read_y(big_sample, 36_c_size_t, v_y) /= 1 .or. v_y /= -0.5_c_double) stop 3
  if (wros_plat_read_z(sample, 36_c_size_t, v_z) /= 1 .or. v_z /= 0.5_c_double) stop 1
  if (wros_plat_read_z(sample, 35_c_size_t, v_z) /= 0) stop 2
  if (wros_plat_read_z(big_sample, 36_c_size_t, v_z) /= 1 .or. v_z /= 0.5_c_double) stop 3
  if (wros_plat_read_w(sample, 36_c_size_t, v_w) /= 1 .or. v_w /= 0.5_c_double) stop 1
  if (wros_plat_read_w(sample, 35_c_size_t, v_w) /= 0) stop 2
  if (wros_plat_read_w(big_sample, 36_c_size_t, v_w) /= 1 .or. v_w /= 0.5_c_double) stop 3
end program main
