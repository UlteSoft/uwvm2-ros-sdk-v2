program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(5) = [ &
    3_c_int8_t, 0_c_int8_t, 0_c_int8_t, -121_c_int8_t, 66_c_int8_t &
  ]
  integer(c_int8_t) :: v_charge_state
  real(c_float) :: v_battery_percentage
  if (wros_plat_read_charge_state(sample, 5_c_size_t, v_charge_state) /= 1 .or. v_charge_state /= 3_c_float) stop 1
  if (wros_plat_read_charge_state(sample, 4_c_size_t, v_charge_state) /= 0) stop 2
  if (wros_plat_read_battery_percentage(sample, 5_c_size_t, v_battery_percentage) /= 1 .or. v_battery_percentage /= 67.5_c_float) stop 1
  if (wros_plat_read_battery_percentage(sample, 4_c_size_t, v_battery_percentage) /= 0) stop 2
end program main
