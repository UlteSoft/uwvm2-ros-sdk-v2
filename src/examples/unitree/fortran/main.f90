program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(48) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 85_c_int8_t,  &
    30_c_int8_t, -5_c_int8_t, -1_c_int8_t, -1_c_int8_t, 42_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -116_c_int8_t, 15_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(48) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 85_c_int8_t,  &
    -1_c_int8_t, -1_c_int8_t, -5_c_int8_t, 30_c_int8_t, 0_c_int8_t, 42_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 15_c_int8_t, -116_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int8_t) :: v_soc
  integer(c_int32_t) :: v_current
  integer(c_int16_t) :: v_cycle
  integer(c_int16_t) :: v_cell_vol
  if (wros_plat_read_soc(sample, 48_c_size_t, v_soc) /= 1 .or. v_soc /= 85_c_int16_t) stop 1
  if (wros_plat_read_soc(sample, 47_c_size_t, v_soc) /= 0) stop 2
  if (wros_plat_read_soc(big_sample, 48_c_size_t, v_soc) /= 1 .or. v_soc /= 85_c_int16_t) stop 3
  if (wros_plat_read_current(sample, 48_c_size_t, v_current) /= 1 .or. v_current /= -1250_c_int16_t) stop 1
  if (wros_plat_read_current(sample, 47_c_size_t, v_current) /= 0) stop 2
  if (wros_plat_read_current(big_sample, 48_c_size_t, v_current) /= 1 .or. v_current /= -1250_c_int16_t) stop 3
  if (wros_plat_read_cycle(sample, 48_c_size_t, v_cycle) /= 1 .or. v_cycle /= 42_c_int16_t) stop 1
  if (wros_plat_read_cycle(sample, 47_c_size_t, v_cycle) /= 0) stop 2
  if (wros_plat_read_cycle(big_sample, 48_c_size_t, v_cycle) /= 1 .or. v_cycle /= 42_c_int16_t) stop 3
  if (wros_plat_read_cell_vol(sample, 48_c_size_t, 1_c_size_t, v_cell_vol) /= 1 .or. v_cell_vol /= 3980_c_int16_t) stop 1
  if (wros_plat_read_cell_vol(sample, 47_c_size_t, 1_c_size_t, v_cell_vol) /= 0) stop 2
  if (wros_plat_read_cell_vol(big_sample, 48_c_size_t, 1_c_size_t, v_cell_vol) /= 1 .or. v_cell_vol /= 3980_c_int16_t) stop 3
end program main
