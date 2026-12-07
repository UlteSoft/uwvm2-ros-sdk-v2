program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(16) = [ &
    1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -96_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 96_c_int8_t, 64_c_int8_t &
  ]
  integer(c_int32_t) :: v_digital_1
  integer(c_int32_t) :: v_digital_2
  real(c_float) :: v_analog_1
  real(c_float) :: v_analog_2
  if (wros_plat_read_digital_1(sample, 16_c_size_t, v_digital_1) /= 1 .or. v_digital_1 /= 1_c_float) stop 1
  if (wros_plat_read_digital_1(sample, 15_c_size_t, v_digital_1) /= 0) stop 2
  if (wros_plat_read_digital_2(sample, 16_c_size_t, v_digital_2) /= 1 .or. v_digital_2 /= 0_c_float) stop 1
  if (wros_plat_read_digital_2(sample, 15_c_size_t, v_digital_2) /= 0) stop 2
  if (wros_plat_read_analog_1(sample, 16_c_size_t, v_analog_1) /= 1 .or. v_analog_1 /= 1.25_c_float) stop 1
  if (wros_plat_read_analog_1(sample, 15_c_size_t, v_analog_1) /= 0) stop 2
  if (wros_plat_read_analog_2(sample, 16_c_size_t, v_analog_2) /= 1 .or. v_analog_2 /= 3.5_c_float) stop 1
  if (wros_plat_read_analog_2(sample, 15_c_size_t, v_analog_2) /= 0) stop 2
end program main
