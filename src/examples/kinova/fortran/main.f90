program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(56) = [ &
    -46_c_int8_t, 4_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    -106_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 62_c_int8_t, 66_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 41_c_int8_t, 66_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int32_t) :: v_feedback_id_identifier
  integer(c_int32_t) :: v_jitter_comm
  real(c_float) :: v_voltage
  real(c_float) :: v_temperature_motor
  if (wros_plat_read_feedback_id_identifier(sample, 56_c_size_t, v_feedback_id_identifier) /= 1 .or. v_feedback_id_identifier /= 1234_c_float) stop 1
  if (wros_plat_read_feedback_id_identifier(sample, 55_c_size_t, v_feedback_id_identifier) /= 0) stop 2
  if (wros_plat_read_jitter_comm(sample, 56_c_size_t, v_jitter_comm) /= 1 .or. v_jitter_comm /= 150_c_float) stop 1
  if (wros_plat_read_jitter_comm(sample, 55_c_size_t, v_jitter_comm) /= 0) stop 2
  if (wros_plat_read_voltage(sample, 56_c_size_t, v_voltage) /= 1 .or. v_voltage /= 47.5_c_float) stop 1
  if (wros_plat_read_voltage(sample, 55_c_size_t, v_voltage) /= 0) stop 2
  if (wros_plat_read_temperature_motor(sample, 56_c_size_t, v_temperature_motor) /= 1 .or. v_temperature_motor /= 42.25_c_float) stop 1
  if (wros_plat_read_temperature_motor(sample, 55_c_size_t, v_temperature_motor) /= 0) stop 2
end program main
