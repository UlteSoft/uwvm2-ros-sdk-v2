program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(5) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 3_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(5) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 3_c_int8_t &
  ]
  integer(c_int8_t) :: v_status
  if (wros_plat_read_status(sample, 5_c_size_t, v_status) /= 1 .or. v_status /= 3_c_int8_t) stop 1
  if (wros_plat_read_status(sample, 4_c_size_t, v_status) /= 0) stop 2
  if (wros_plat_read_status(big_sample, 5_c_size_t, v_status) /= 1 .or. v_status /= 3_c_int8_t) stop 3
end program main
