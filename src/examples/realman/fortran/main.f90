program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(13) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 2_c_int8_t, 1_c_int8_t, 2_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(13) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 2_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 1_c_int8_t, 2_c_int8_t, 2_c_int8_t &
  ]
  integer(c_int16_t) :: v_joint_error
  integer(c_int8_t) :: v_dof
  if (wros_plat_read_joint_error(sample, 13_c_size_t, 1_c_size_t, v_joint_error) /= 1 .or. v_joint_error /= 258_c_int8_t) stop 1
  if (wros_plat_read_joint_error(sample, 12_c_size_t, 1_c_size_t, v_joint_error) /= 0) stop 2
  if (wros_plat_read_joint_error(big_sample, 13_c_size_t, 1_c_size_t, v_joint_error) /= 1 .or. v_joint_error /= 258_c_int8_t) stop 3
  if (wros_plat_read_dof(sample, 13_c_size_t, v_dof) /= 1 .or. v_dof /= 2_c_int8_t) stop 1
  if (wros_plat_read_dof(sample, 12_c_size_t, v_dof) /= 0) stop 2
  if (wros_plat_read_dof(big_sample, 13_c_size_t, v_dof) /= 1 .or. v_dof /= 2_c_int8_t) stop 3
end program main
