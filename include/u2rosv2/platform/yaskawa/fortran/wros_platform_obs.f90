module wros_platform_obs
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    function wros_plat_read_number(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_number")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_int32_t), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_sub_code(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_sub_code")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_int32_t), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_datetime_sec(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_datetime_sec")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_int32_t), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_datetime_nanosec(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_datetime_nanosec")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_int32_t), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
  end interface
end module wros_platform_obs
