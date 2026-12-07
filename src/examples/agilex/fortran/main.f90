program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(44) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 96_c_int8_t, 82_c_int8_t, 64_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 32_c_int8_t, 72_c_int8_t, 64_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -8_c_int8_t, -65_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  real(c_double) :: v_soc
  real(c_double) :: v_battery_voltage
  real(c_double) :: v_battery_current
  integer(c_int8_t) :: v_alarm_status_1
  if (wros_plat_read_soc(sample, 44_c_size_t, v_soc) /= 1 .or. v_soc /= 73.5_c_double) stop 1
  if (wros_plat_read_soc(sample, 43_c_size_t, v_soc) /= 0) stop 2
  if (wros_plat_read_battery_voltage(sample, 44_c_size_t, v_battery_voltage) /= 1 .or. v_battery_voltage /= 48.25_c_double) stop 1
  if (wros_plat_read_battery_voltage(sample, 43_c_size_t, v_battery_voltage) /= 0) stop 2
  if (wros_plat_read_battery_current(sample, 44_c_size_t, v_battery_current) /= 1 .or. v_battery_current /= -1.5_c_double) stop 1
  if (wros_plat_read_battery_current(sample, 43_c_size_t, v_battery_current) /= 0) stop 2
  if (wros_plat_read_alarm_status_1(sample, 44_c_size_t, v_alarm_status_1) /= 1 .or. v_alarm_status_1 /= 2_c_int8_t) stop 1
  if (wros_plat_read_alarm_status_1(sample, 43_c_size_t, v_alarm_status_1) /= 0) stop 2
end program main
