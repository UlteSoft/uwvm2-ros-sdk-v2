module wros_platform_obs
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    function wros_plat_recode_observation(src, n, dst, cap, reading, bits) result(written) bind(c)
      import c_int8_t, c_int32_t, c_int64_t, c_size_t
      integer(c_int8_t), intent(in) :: src(*)
      integer(c_int8_t), intent(inout) :: dst(*)
      integer(c_size_t), value :: n, cap
      integer(c_int32_t), value :: reading
      integer(c_int64_t), value :: bits
      integer(c_size_t) :: written
    end function
    function wros_plat_read_voltage(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_voltage")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_int32_t), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_current(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_current")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_int32_t), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_percentage(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_percentage")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_int8_t), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_temperatures(data, sz, idx, out_v) result(ok) bind(c, name="wros_plat_read_temperatures")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_size_t), value :: idx
      integer(c_int16_t), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
  end interface
end module wros_platform_obs
