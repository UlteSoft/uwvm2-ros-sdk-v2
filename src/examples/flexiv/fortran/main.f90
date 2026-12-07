program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(6) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 6_c_int8_t, 1_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(6) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 6_c_int8_t, 1_c_int8_t &
  ]
  integer(c_int8_t) :: v_pin
  integer(c_int8_t) :: v_state
  if (wros_plat_read_pin(sample, 6_c_size_t, v_pin) /= 1 .or. v_pin /= 6_c_int8_t) stop 1
  if (wros_plat_read_pin(sample, 5_c_size_t, v_pin) /= 0) stop 2
  if (wros_plat_read_pin(big_sample, 6_c_size_t, v_pin) /= 1 .or. v_pin /= 6_c_int8_t) stop 3
  if (wros_plat_read_state(sample, 6_c_size_t, v_state) /= 1 .or. v_state /= 1_c_int8_t) stop 1
  if (wros_plat_read_state(sample, 5_c_size_t, v_state) /= 0) stop 2
  if (wros_plat_read_state(big_sample, 6_c_size_t, v_state) /= 1 .or. v_state /= 1_c_int8_t) stop 3
end program main
