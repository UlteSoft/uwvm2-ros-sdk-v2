program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(8) = [ &
    45_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, -128_c_int8_t, 23_c_int8_t, -76_c_int8_t, 44_c_int8_t &
  ]
  integer(c_int32_t) :: v_data_sec
  integer(c_int32_t) :: v_data_nsec
  if (wros_plat_read_data_sec(sample, 8_c_size_t, v_data_sec) /= 1 .or. v_data_sec /= 301_c_int32_t) stop 1
  if (wros_plat_read_data_sec(sample, 7_c_size_t, v_data_sec) /= 0) stop 2
  if (wros_plat_read_data_nsec(sample, 8_c_size_t, v_data_nsec) /= 1 .or. v_data_nsec /= 750000000_c_int32_t) stop 1
  if (wros_plat_read_data_nsec(sample, 7_c_size_t, v_data_nsec) /= 0) stop 2
end program main
