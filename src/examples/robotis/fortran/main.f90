program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(49) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 5_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    102_c_int8_t, 114_c_int8_t, 97_c_int8_t, 109_c_int8_t, 101_c_int8_t, 3_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -105_c_int8_t, -1_c_int8_t, -1_c_int8_t,  &
    -1_c_int8_t, 44_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 68_c_int8_t,  &
    65_c_int8_t &
  ]
  integer(c_int8_t) :: v_bumper
  integer(c_int32_t) :: v_left_encoder
  integer(c_int32_t) :: v_right_encoder
  real(c_float) :: v_battery
  if (wros_plat_read_bumper(sample, 49_c_size_t, v_bumper) /= 1 .or. v_bumper /= 3_c_float) stop 1
  if (wros_plat_read_bumper(sample, 48_c_size_t, v_bumper) /= 0) stop 2
  if (wros_plat_read_left_encoder(sample, 49_c_size_t, v_left_encoder) /= 1 .or. v_left_encoder /= -105_c_float) stop 1
  if (wros_plat_read_left_encoder(sample, 48_c_size_t, v_left_encoder) /= 0) stop 2
  if (wros_plat_read_right_encoder(sample, 49_c_size_t, v_right_encoder) /= 1 .or. v_right_encoder /= 300_c_float) stop 1
  if (wros_plat_read_right_encoder(sample, 48_c_size_t, v_right_encoder) /= 0) stop 2
  if (wros_plat_read_battery(sample, 49_c_size_t, v_battery) /= 1 .or. v_battery /= 12.25_c_float) stop 1
  if (wros_plat_read_battery(sample, 48_c_size_t, v_battery) /= 0) stop 2
end program main
