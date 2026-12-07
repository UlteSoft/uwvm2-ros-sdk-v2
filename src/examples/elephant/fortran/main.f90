program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(3) = [ &
    1_c_int8_t, -1_c_int8_t, 2_c_int8_t &
  ]
  integer(c_int8_t) :: v_status
  integer(c_int8_t) :: v_pin1
  integer(c_int8_t) :: v_pin2
  if (wros_plat_read_status(sample, 3_c_size_t, v_status) /= 1 .or. v_status /= 1_c_int8_t) stop 1
  if (wros_plat_read_status(sample, 2_c_size_t, v_status) /= 0) stop 2
  if (wros_plat_read_pin1(sample, 3_c_size_t, v_pin1) /= 1 .or. v_pin1 /= -1_c_int8_t) stop 1
  if (wros_plat_read_pin1(sample, 2_c_size_t, v_pin1) /= 0) stop 2
  if (wros_plat_read_pin2(sample, 3_c_size_t, v_pin2) /= 1 .or. v_pin2 /= 2_c_int8_t) stop 1
  if (wros_plat_read_pin2(sample, 2_c_size_t, v_pin2) /= 0) stop 2
end program main
