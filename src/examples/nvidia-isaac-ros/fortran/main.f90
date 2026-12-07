program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int8_t), parameter :: sample(20) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    -128_c_int8_t, 2_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(20) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t,  &
    0_c_int8_t, 0_c_int8_t, 2_c_int8_t, -128_c_int8_t &
  ]
  integer(c_int8_t) :: v_rank
  integer(c_int32_t) :: v_dims
  if (wros_plat_read_rank(sample, 20_c_size_t, v_rank) /= 1 .or. v_rank /= 2_c_int32_t) stop 1
  if (wros_plat_read_rank(sample, 19_c_size_t, v_rank) /= 0) stop 2
  if (wros_plat_read_rank(big_sample, 20_c_size_t, v_rank) /= 1 .or. v_rank /= 2_c_int32_t) stop 3
  if (wros_plat_read_dims(sample, 20_c_size_t, 1_c_size_t, v_dims) /= 1 .or. v_dims /= 640_c_int32_t) stop 1
  if (wros_plat_read_dims(sample, 19_c_size_t, 1_c_size_t, v_dims) /= 0) stop 2
  if (wros_plat_read_dims(big_sample, 20_c_size_t, 1_c_size_t, v_dims) /= 1 .or. v_dims /= 640_c_int32_t) stop 3
end program main
