program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(44) = [ &
    0_c_int8_t, 110_c_int8_t, -66_c_int8_t, 0_c_int8_t, 0_c_int8_t, -52_c_int8_t, -9_c_int8_t, -1_c_int8_t,  &
    -1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 65_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, -3_c_int8_t, -1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int32_t) :: v_voltage
  integer(c_int32_t) :: v_current
  integer(c_int8_t) :: v_percentage
  integer(c_int16_t) :: v_temperatures
  if (wros_plat_read_voltage(sample, 44_c_size_t, v_voltage) /= 1 .or. v_voltage /= 48750_c_int16_t) stop 1
  if (wros_plat_read_voltage(sample, 43_c_size_t, v_voltage) /= 0) stop 2
  if (wros_plat_read_current(sample, 44_c_size_t, v_current) /= 1 .or. v_current /= -2100_c_int16_t) stop 1
  if (wros_plat_read_current(sample, 43_c_size_t, v_current) /= 0) stop 2
  if (wros_plat_read_percentage(sample, 44_c_size_t, v_percentage) /= 1 .or. v_percentage /= 65_c_int16_t) stop 1
  if (wros_plat_read_percentage(sample, 43_c_size_t, v_percentage) /= 0) stop 2
  if (wros_plat_read_temperatures(sample, 44_c_size_t, 1_c_size_t, v_temperatures) /= 1 .or. v_temperatures /= -3_c_int16_t) stop 1
  if (wros_plat_read_temperatures(sample, 43_c_size_t, 1_c_size_t, v_temperatures) /= 0) stop 2
end program main
