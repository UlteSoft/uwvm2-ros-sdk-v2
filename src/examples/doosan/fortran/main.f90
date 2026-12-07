program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(42) = [ &
    2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 3_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    -7_c_int8_t, -1_c_int8_t, -1_c_int8_t, -1_c_int8_t, 6_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    106_c_int8_t, 111_c_int8_t, 105_c_int8_t, 110_c_int8_t, 116_c_int8_t, 48_c_int8_t, 6_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 106_c_int8_t, 111_c_int8_t, 105_c_int8_t, 110_c_int8_t, 116_c_int8_t, 49_c_int8_t,  &
    6_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 106_c_int8_t, 111_c_int8_t, 105_c_int8_t, 110_c_int8_t,  &
    116_c_int8_t, 50_c_int8_t &
  ]
  integer(c_int32_t) :: v_level
  integer(c_int32_t) :: v_group
  integer(c_int32_t) :: v_index
  if (wros_plat_read_level(sample, 42_c_size_t, v_level) /= 1 .or. v_level /= 2_c_int32_t) stop 1
  if (wros_plat_read_level(sample, 41_c_size_t, v_level) /= 0) stop 2
  if (wros_plat_read_group(sample, 42_c_size_t, v_group) /= 1 .or. v_group /= 3_c_int32_t) stop 1
  if (wros_plat_read_group(sample, 41_c_size_t, v_group) /= 0) stop 2
  if (wros_plat_read_index(sample, 42_c_size_t, v_index) /= 1 .or. v_index /= -7_c_int32_t) stop 1
  if (wros_plat_read_index(sample, 41_c_size_t, v_index) /= 0) stop 2
end program main
