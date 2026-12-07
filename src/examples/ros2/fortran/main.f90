program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(12) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, -2_c_int8_t, -1_c_int8_t, -1_c_int8_t, -1_c_int8_t,  &
    0_c_int8_t, -93_c_int8_t, -31_c_int8_t, 17_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(12) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -1_c_int8_t, -1_c_int8_t, -1_c_int8_t, -2_c_int8_t,  &
    17_c_int8_t, -31_c_int8_t, -93_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int32_t) :: v_sec
  integer(c_int32_t) :: v_nanosec
  if (wros_plat_read_sec(sample, 12_c_size_t, v_sec) /= 1 .or. v_sec /= -2_c_int32_t) stop 1
  if (wros_plat_read_sec(sample, 11_c_size_t, v_sec) /= 0) stop 2
  if (wros_plat_read_sec(big_sample, 12_c_size_t, v_sec) /= 1 .or. v_sec /= -2_c_int32_t) stop 3
  if (wros_plat_read_nanosec(sample, 12_c_size_t, v_nanosec) /= 1 .or. v_nanosec /= 300000000_c_int32_t) stop 1
  if (wros_plat_read_nanosec(sample, 11_c_size_t, v_nanosec) /= 0) stop 2
  if (wros_plat_read_nanosec(big_sample, 12_c_size_t, v_nanosec) /= 1 .or. v_nanosec /= 300000000_c_int32_t) stop 3
end program main
