program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(24) = [ &
    4_c_int8_t, 0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    66_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int8_t) :: v_fs_filetype
  integer(c_int16_t) :: v_fs_flags
  integer(c_int64_t) :: v_fs_rights_base
  integer(c_int64_t) :: v_fs_rights_inheriting
  if (wros_plat_read_fs_filetype(sample, 24_c_size_t, v_fs_filetype) /= 1 .or. v_fs_filetype /= 4_c_int64_t) stop 1
  if (wros_plat_read_fs_filetype(sample, 23_c_size_t, v_fs_filetype) /= 0) stop 2
  if (wros_plat_read_fs_flags(sample, 24_c_size_t, v_fs_flags) /= 1 .or. v_fs_flags /= 1_c_int64_t) stop 1
  if (wros_plat_read_fs_flags(sample, 23_c_size_t, v_fs_flags) /= 0) stop 2
  if (wros_plat_read_fs_rights_base(sample, 24_c_size_t, v_fs_rights_base) /= 1 .or. v_fs_rights_base /= 66_c_int64_t) stop 1
  if (wros_plat_read_fs_rights_base(sample, 23_c_size_t, v_fs_rights_base) /= 0) stop 2
  if (wros_plat_read_fs_rights_inheriting(sample, 24_c_size_t, v_fs_rights_inheriting) /= 1 .or. v_fs_rights_inheriting /= 4294967297_c_int64_t) stop 1
  if (wros_plat_read_fs_rights_inheriting(sample, 23_c_size_t, v_fs_rights_inheriting) /= 0) stop 2
end program main
