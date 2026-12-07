program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(196) = [ &
    74_c_int8_t, -66_c_int8_t, -59_c_int8_t, 47_c_int8_t, 23_c_int8_t, -19_c_int8_t, -47_c_int8_t, 31_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 6_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -65_c_int8_t, -64_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, -32_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, -48_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, -24_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int64_t) :: v_timestamp
  real(c_double) :: v_q
  real(c_double) :: v_q_dot
  real(c_double) :: v_lf_touch
  real(c_double) :: v_rf_touch
  if (wros_plat_read_timestamp(sample, 196_c_size_t, v_timestamp) /= 1 .or. v_timestamp /= 4294967302_c_double) stop 1
  if (wros_plat_read_timestamp(sample, 195_c_size_t, v_timestamp) /= 0) stop 2
  if (wros_plat_read_q(sample, 196_c_size_t, 1_c_size_t, v_q) /= 1 .or. v_q /= -0.125_c_double) stop 1
  if (wros_plat_read_q(sample, 195_c_size_t, 1_c_size_t, v_q) /= 0) stop 2
  if (wros_plat_read_q_dot(sample, 196_c_size_t, 1_c_size_t, v_q_dot) /= 1 .or. v_q_dot /= 0.5_c_double) stop 1
  if (wros_plat_read_q_dot(sample, 195_c_size_t, 1_c_size_t, v_q_dot) /= 0) stop 2
  if (wros_plat_read_lf_touch(sample, 196_c_size_t, v_lf_touch) /= 1 .or. v_lf_touch /= 0.25_c_double) stop 1
  if (wros_plat_read_lf_touch(sample, 195_c_size_t, v_lf_touch) /= 0) stop 2
  if (wros_plat_read_rf_touch(sample, 196_c_size_t, v_rf_touch) /= 1 .or. v_rf_touch /= 0.75_c_double) stop 1
  if (wros_plat_read_rf_touch(sample, 195_c_size_t, v_rf_touch) /= 0) stop 2
end program main
