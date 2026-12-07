program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(68) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 62_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 64_c_int8_t, 63_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -128_c_int8_t, -66_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  real(c_float) :: v_eef_9d
  real(c_float) :: v_gripper_position
  real(c_float) :: v_joint_position
  if (wros_plat_read_eef_9d(sample, 68_c_size_t, 1_c_size_t, v_eef_9d) /= 1 .or. v_eef_9d /= 0.125_c_float) stop 1
  if (wros_plat_read_eef_9d(sample, 67_c_size_t, 1_c_size_t, v_eef_9d) /= 0) stop 2
  if (wros_plat_read_gripper_position(sample, 68_c_size_t, v_gripper_position) /= 1 .or. v_gripper_position /= 0.75_c_float) stop 1
  if (wros_plat_read_gripper_position(sample, 67_c_size_t, v_gripper_position) /= 0) stop 2
  if (wros_plat_read_joint_position(sample, 68_c_size_t, 1_c_size_t, v_joint_position) /= 1 .or. v_joint_position /= -0.25_c_float) stop 1
  if (wros_plat_read_joint_position(sample, 67_c_size_t, 1_c_size_t, v_joint_position) /= 0) stop 2
end program main
