program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(1) = [ &
    3_c_int8_t &
  ]
  integer(c_int8_t) :: v_state
  if (wros_plat_read_state(sample, 1_c_size_t, v_state) /= 1 .or. v_state /= 3_c_int8_t) stop 1
  if (wros_plat_read_state(sample, 0_c_size_t, v_state) /= 0) stop 2
end program main
