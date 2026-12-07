program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(12) = [ &
    0_c_int8_t, 0_c_int8_t, 72_c_int8_t, 65_c_int8_t, 0_c_int8_t, 0_c_int8_t, 48_c_int8_t, -64_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t &
  ]
  real(c_float) :: v_x
  real(c_float) :: v_y
  real(c_float) :: v_z
  if (wros_plat_read_x(sample, 12_c_size_t, v_x) /= 1 .or. v_x /= 12.5_c_float) stop 1
  if (wros_plat_read_x(sample, 11_c_size_t, v_x) /= 0) stop 2
  if (wros_plat_read_y(sample, 12_c_size_t, v_y) /= 1 .or. v_y /= -2.75_c_float) stop 1
  if (wros_plat_read_y(sample, 11_c_size_t, v_y) /= 0) stop 2
  if (wros_plat_read_z(sample, 12_c_size_t, v_z) /= 1 .or. v_z /= 0.5_c_float) stop 1
  if (wros_plat_read_z(sample, 11_c_size_t, v_z) /= 0) stop 2
end program main
