module wros_platform_obs
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    function wros_plat_read_fs_filetype(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_fs_filetype")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_int8_t), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_fs_flags(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_fs_flags")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_int16_t), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_fs_rights_base(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_fs_rights_base")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_int64_t), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_fs_rights_inheriting(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_fs_rights_inheriting")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_int64_t), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
  end interface
end module wros_platform_obs
