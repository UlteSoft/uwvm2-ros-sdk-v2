program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(12) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 5_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    -96_c_int8_t, -84_c_int8_t, -71_c_int8_t, 3_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(12) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 5_c_int8_t,  &
    3_c_int8_t, -71_c_int8_t, -84_c_int8_t, -96_c_int8_t &
  ]
  integer(c_int32_t) :: v_clock_sec
  integer(c_int32_t) :: v_clock_nanosec
  if (wros_plat_read_clock_sec(sample, 12_c_size_t, v_clock_sec) /= 1 .or. v_clock_sec /= 5_c_int32_t) stop 1
  if (wros_plat_read_clock_sec(sample, 11_c_size_t, v_clock_sec) /= 0) stop 2
  if (wros_plat_read_clock_sec(big_sample, 12_c_size_t, v_clock_sec) /= 1 .or. v_clock_sec /= 5_c_int32_t) stop 3
  if (wros_plat_read_clock_nanosec(sample, 12_c_size_t, v_clock_nanosec) /= 1 .or. v_clock_nanosec /= 62500000_c_int32_t) stop 1
  if (wros_plat_read_clock_nanosec(sample, 11_c_size_t, v_clock_nanosec) /= 0) stop 2
  if (wros_plat_read_clock_nanosec(big_sample, 12_c_size_t, v_clock_nanosec) /= 1 .or. v_clock_nanosec /= 62500000_c_int32_t) stop 3
end program main
