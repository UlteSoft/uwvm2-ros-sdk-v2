program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(6) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 1_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(6) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 1_c_int8_t &
  ]
  integer(c_int8_t) :: v_is_enable
  integer(c_int8_t) :: v_is_connected
  if (wros_plat_read_is_enable(sample, 6_c_size_t, v_is_enable) /= 1 .or. v_is_enable /= 0_c_int8_t) stop 1
  if (wros_plat_read_is_enable(sample, 5_c_size_t, v_is_enable) /= 0) stop 2
  if (wros_plat_read_is_enable(big_sample, 6_c_size_t, v_is_enable) /= 1 .or. v_is_enable /= 0_c_int8_t) stop 3
  if (wros_plat_read_is_connected(sample, 6_c_size_t, v_is_connected) /= 1 .or. v_is_connected /= 1_c_int8_t) stop 1
  if (wros_plat_read_is_connected(sample, 5_c_size_t, v_is_connected) /= 0) stop 2
  if (wros_plat_read_is_connected(big_sample, 6_c_size_t, v_is_connected) /= 1 .or. v_is_connected /= 1_c_int8_t) stop 3
end program main
