program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(24) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -65_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -96_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 64_c_int8_t, 63_c_int8_t &
  ]
  real(c_float) :: v_x
  real(c_float) :: v_y
  real(c_float) :: v_z
  if (wros_plat_read_x(sample, 24_c_size_t, 1_c_size_t, v_x) /= 1 .or. v_x /= -0.5_c_float) stop 1
  if (wros_plat_read_x(sample, 23_c_size_t, 1_c_size_t, v_x) /= 0) stop 2
  if (wros_plat_read_y(sample, 24_c_size_t, 1_c_size_t, v_y) /= 1 .or. v_y /= 1.25_c_float) stop 1
  if (wros_plat_read_y(sample, 23_c_size_t, 1_c_size_t, v_y) /= 0) stop 2
  if (wros_plat_read_z(sample, 24_c_size_t, 1_c_size_t, v_z) /= 1 .or. v_z /= 0.75_c_float) stop 1
  if (wros_plat_read_z(sample, 23_c_size_t, 1_c_size_t, v_z) /= 0) stop 2
end program main
