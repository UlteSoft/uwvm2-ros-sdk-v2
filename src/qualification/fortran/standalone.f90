subroutine start() bind(c, name="_start")
  use, intrinsic :: iso_c_binding, only: c_int
  implicit none
  integer(c_int), volatile :: values(4)
  integer(c_int) :: total, i

  do i = 1, 4
    values(i) = i*i
  end do
  total = 0
  do i = 1, 4
    total = total + values(i)
  end do
  ! The bounded test launcher expects a clean return.
  do while (total /= 30)
  end do
end subroutine
