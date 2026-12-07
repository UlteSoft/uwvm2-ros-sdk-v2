program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(44) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 6_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    102_c_int8_t, 114_c_int8_t, 97_c_int8_t, 109_c_int8_t, 101_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    120_c_int8_t, 86_c_int8_t, 52_c_int8_t, 18_c_int8_t, -79_c_int8_t, -53_c_int8_t, 116_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 5_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(44) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 6_c_int8_t,  &
    102_c_int8_t, 114_c_int8_t, 97_c_int8_t, 109_c_int8_t, 101_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    18_c_int8_t, 52_c_int8_t, 86_c_int8_t, 120_c_int8_t, 0_c_int8_t, 116_c_int8_t, -53_c_int8_t, -79_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 1_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 5_c_int8_t &
  ]
  integer(c_int32_t) :: v_left_ticks
  integer(c_int32_t) :: v_right_ticks
  integer(c_int64_t) :: v_encoder_timestamp
  if (wros_plat_read_left_ticks(sample, 44_c_size_t, v_left_ticks) /= 1 .or. v_left_ticks /= 305419896_c_int64_t) stop 1
  if (wros_plat_read_left_ticks(sample, 43_c_size_t, v_left_ticks) /= 0) stop 2
  if (wros_plat_read_left_ticks(big_sample, 44_c_size_t, v_left_ticks) /= 1 .or. v_left_ticks /= 305419896_c_int64_t) stop 3
  if (wros_plat_read_right_ticks(sample, 44_c_size_t, v_right_ticks) /= 1 .or. v_right_ticks /= 7654321_c_int64_t) stop 1
  if (wros_plat_read_right_ticks(sample, 43_c_size_t, v_right_ticks) /= 0) stop 2
  if (wros_plat_read_right_ticks(big_sample, 44_c_size_t, v_right_ticks) /= 1 .or. v_right_ticks /= 7654321_c_int64_t) stop 3
  if (wros_plat_read_encoder_timestamp(sample, 44_c_size_t, v_encoder_timestamp) /= 1 .or. v_encoder_timestamp /= 4294967301_c_int64_t) stop 1
  if (wros_plat_read_encoder_timestamp(sample, 43_c_size_t, v_encoder_timestamp) /= 0) stop 2
  if (wros_plat_read_encoder_timestamp(big_sample, 44_c_size_t, v_encoder_timestamp) /= 1 .or. v_encoder_timestamp /= 4294967301_c_int64_t) stop 3
end program main
