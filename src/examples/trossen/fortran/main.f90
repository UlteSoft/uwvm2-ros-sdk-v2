program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(36) = [ &
    2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 6_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    106_c_int8_t, 111_c_int8_t, 105_c_int8_t, 110_c_int8_t, 116_c_int8_t, 48_c_int8_t, 6_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 106_c_int8_t, 111_c_int8_t, 105_c_int8_t, 110_c_int8_t, 116_c_int8_t, 49_c_int8_t,  &
    2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    41_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int32_t) :: v_temps
  if (wros_plat_read_temps(sample, 36_c_size_t, 1_c_size_t, v_temps) /= 1 .or. v_temps /= 41_c_int32_t) stop 1
  if (wros_plat_read_temps(sample, 35_c_size_t, 1_c_size_t, v_temps) /= 0) stop 2
end program main
