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
    function wros_plat_read_timestamp(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_timestamp")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_int64_t), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_q(data, sz, idx, out_v) result(ok) bind(c, name="wros_plat_read_q")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_size_t), value :: idx
      real(c_double), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_q_dot(data, sz, idx, out_v) result(ok) bind(c, name="wros_plat_read_q_dot")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      integer(c_size_t), value :: idx
      real(c_double), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_lf_touch(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_lf_touch")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      real(c_double), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
    function wros_plat_read_rf_touch(data, sz, out_v) result(ok) bind(c, name="wros_plat_read_rf_touch")
      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_size_t), value :: sz
      real(c_double), intent(out) :: out_v
      integer(c_int32_t) :: ok
    end function
  end interface
end module wros_platform_obs
