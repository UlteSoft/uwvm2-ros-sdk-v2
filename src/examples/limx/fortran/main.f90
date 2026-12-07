program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(38) = [ &
    12_c_int8_t, 2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 5_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    102_c_int8_t, 114_c_int8_t, 97_c_int8_t, 109_c_int8_t, 101_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -28_c_int8_t, 63_c_int8_t, 5_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 102_c_int8_t, 114_c_int8_t, 97_c_int8_t, 109_c_int8_t, 101_c_int8_t &
  ]
  real(c_double) :: v_estimate_height
  integer(c_int32_t) :: v_header_seq
  if (wros_plat_read_estimate_height(sample, 38_c_size_t, v_estimate_height) /= 1 .or. v_estimate_height /= 0.625_c_double) stop 1
  if (wros_plat_read_estimate_height(sample, 37_c_size_t, v_estimate_height) /= 0) stop 2
  if (wros_plat_read_header_seq(sample, 38_c_size_t, v_header_seq) /= 1 .or. v_header_seq /= 524_c_int32_t) stop 1
  if (wros_plat_read_header_seq(sample, 37_c_size_t, v_header_seq) /= 0) stop 2
end program main
