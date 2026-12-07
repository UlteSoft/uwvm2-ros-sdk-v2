program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(32) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 3_c_int8_t, 4_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    6_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 102_c_int8_t, 114_c_int8_t, 97_c_int8_t, 109_c_int8_t,  &
    101_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -2_c_int8_t, -1_c_int8_t, -1_c_int8_t, -1_c_int8_t,  &
    -1_c_int8_t, -1_c_int8_t, -1_c_int8_t, -1_c_int8_t, -24_c_int8_t, 3_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(32) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 4_c_int8_t, 3_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 6_c_int8_t, 102_c_int8_t, 114_c_int8_t, 97_c_int8_t, 109_c_int8_t,  &
    101_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -1_c_int8_t, -1_c_int8_t, -1_c_int8_t, -2_c_int8_t,  &
    -1_c_int8_t, -1_c_int8_t, -1_c_int8_t, -1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 3_c_int8_t, -24_c_int8_t &
  ]
  integer(c_int32_t) :: v_number
  integer(c_int32_t) :: v_sub_code
  integer(c_int32_t) :: v_datetime_sec
  integer(c_int32_t) :: v_datetime_nanosec
  if (wros_plat_read_number(sample, 32_c_size_t, v_number) /= 1 .or. v_number /= 1027_c_int32_t) stop 1
  if (wros_plat_read_number(sample, 31_c_size_t, v_number) /= 0) stop 2
  if (wros_plat_read_number(big_sample, 32_c_size_t, v_number) /= 1 .or. v_number /= 1027_c_int32_t) stop 3
  if (wros_plat_read_sub_code(sample, 32_c_size_t, v_sub_code) /= 1 .or. v_sub_code /= -2_c_int32_t) stop 1
  if (wros_plat_read_sub_code(sample, 31_c_size_t, v_sub_code) /= 0) stop 2
  if (wros_plat_read_sub_code(big_sample, 32_c_size_t, v_sub_code) /= 1 .or. v_sub_code /= -2_c_int32_t) stop 3
  if (wros_plat_read_datetime_sec(sample, 32_c_size_t, v_datetime_sec) /= 1 .or. v_datetime_sec /= -1_c_int32_t) stop 1
  if (wros_plat_read_datetime_sec(sample, 31_c_size_t, v_datetime_sec) /= 0) stop 2
  if (wros_plat_read_datetime_sec(big_sample, 32_c_size_t, v_datetime_sec) /= 1 .or. v_datetime_sec /= -1_c_int32_t) stop 3
  if (wros_plat_read_datetime_nanosec(sample, 32_c_size_t, v_datetime_nanosec) /= 1 .or. v_datetime_nanosec /= 1000_c_int32_t) stop 1
  if (wros_plat_read_datetime_nanosec(sample, 31_c_size_t, v_datetime_nanosec) /= 0) stop 2
  if (wros_plat_read_datetime_nanosec(big_sample, 32_c_size_t, v_datetime_nanosec) /= 1 .or. v_datetime_nanosec /= 1000_c_int32_t) stop 3
end program main
