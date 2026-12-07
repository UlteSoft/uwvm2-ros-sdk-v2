program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(34) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 24_c_int8_t, 65_c_int8_t, -120_c_int8_t, -1_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 1_c_int8_t, 2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 120_c_int8_t, 86_c_int8_t, 52_c_int8_t, 18_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t &
  ]
  real(c_float) :: v_ax
  real(c_float) :: v_az
  integer(c_int16_t) :: v_a0
  integer(c_int32_t) :: v_single_tap_count
  integer(c_int32_t) :: v_timestamp
  if (wros_plat_read_ax(sample, 34_c_size_t, v_ax) /= 1 .or. v_ax /= 0.5_c_float) stop 1
  if (wros_plat_read_ax(sample, 33_c_size_t, v_ax) /= 0) stop 2
  if (wros_plat_read_az(sample, 34_c_size_t, v_az) /= 1 .or. v_az /= 9.5_c_float) stop 1
  if (wros_plat_read_az(sample, 33_c_size_t, v_az) /= 0) stop 2
  if (wros_plat_read_a0(sample, 34_c_size_t, v_a0) /= 1 .or. v_a0 /= -120_c_int32_t) stop 1
  if (wros_plat_read_a0(sample, 33_c_size_t, v_a0) /= 0) stop 2
  if (wros_plat_read_single_tap_count(sample, 34_c_size_t, v_single_tap_count) /= 1 .or. v_single_tap_count /= 513_c_int32_t) stop 1
  if (wros_plat_read_single_tap_count(sample, 33_c_size_t, v_single_tap_count) /= 0) stop 2
  if (wros_plat_read_timestamp(sample, 34_c_size_t, v_timestamp) /= 1 .or. v_timestamp /= 305419896_c_int32_t) stop 1
  if (wros_plat_read_timestamp(sample, 33_c_size_t, v_timestamp) /= 0) stop 2
end program main
