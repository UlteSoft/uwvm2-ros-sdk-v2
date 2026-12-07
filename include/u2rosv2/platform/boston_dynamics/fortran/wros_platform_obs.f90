module wros_platform_obs
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    function wros_plat_read_x(data, sz, idx, out_v) result(ok) bind(c, name="wros_plat_read_x")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_size_t), value :: idx
      real(c_float), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_y(data, sz, idx, out_v) result(ok) bind(c, name="wros_plat_read_y")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_size_t), value :: idx
      real(c_float), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_z(data, sz, idx, out_v) result(ok) bind(c, name="wros_plat_read_z")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_size_t), value :: idx
      real(c_float), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
  end interface
end module wros_platform_obs
