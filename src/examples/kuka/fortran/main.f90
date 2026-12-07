program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(13) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 2_c_int8_t, 1_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 3_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(13) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 2_c_int8_t, 1_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 3_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int8_t) :: v_cycle_time
  integer(c_int8_t) :: v_drives_powered
  integer(c_int8_t) :: v_guard_stop
  integer(c_int8_t) :: v_operation_mode
  if (wros_plat_read_cycle_time(sample, 13_c_size_t, v_cycle_time) /= 1 .or. v_cycle_time /= 2_c_int8_t) stop 1
  if (wros_plat_read_cycle_time(sample, 12_c_size_t, v_cycle_time) /= 0) stop 2
  if (wros_plat_read_cycle_time(big_sample, 13_c_size_t, v_cycle_time) /= 1 .or. v_cycle_time /= 2_c_int8_t) stop 3
  if (wros_plat_read_drives_powered(sample, 13_c_size_t, v_drives_powered) /= 1 .or. v_drives_powered /= 1_c_int8_t) stop 1
  if (wros_plat_read_drives_powered(sample, 12_c_size_t, v_drives_powered) /= 0) stop 2
  if (wros_plat_read_drives_powered(big_sample, 13_c_size_t, v_drives_powered) /= 1 .or. v_drives_powered /= 1_c_int8_t) stop 3
  if (wros_plat_read_guard_stop(sample, 13_c_size_t, v_guard_stop) /= 1 .or. v_guard_stop /= 0_c_int8_t) stop 1
  if (wros_plat_read_guard_stop(sample, 12_c_size_t, v_guard_stop) /= 0) stop 2
  if (wros_plat_read_guard_stop(big_sample, 13_c_size_t, v_guard_stop) /= 1 .or. v_guard_stop /= 0_c_int8_t) stop 3
  if (wros_plat_read_operation_mode(sample, 13_c_size_t, v_operation_mode) /= 1 .or. v_operation_mode /= 3_c_int8_t) stop 1
  if (wros_plat_read_operation_mode(sample, 12_c_size_t, v_operation_mode) /= 0) stop 2
  if (wros_plat_read_operation_mode(big_sample, 13_c_size_t, v_operation_mode) /= 1 .or. v_operation_mode /= 3_c_int8_t) stop 3
end program main
